// A small safe calculator for the sizes and positions of furniture parts: numbers, + - * / %, parentheses, comparisons, names
// (parameters, earlier parts: `base.x2`), and the functions min, max, ceil, floor, round, abs, sqrt, if(cond, a, b). No eval.
export type Scope = Record<string, number>;

export class CalcError extends Error {}

type Tok = { t: 'num'; v: number } | { t: 'id'; v: string } | { t: 'op'; v: string };

function tokens(src: string): Tok[] {
  const out: Tok[] = [];
  let i = 0;
  while (i < src.length) {
    const c = src[i];
    if (/\s/.test(c)) i++;
    else if (/[0-9.]/.test(c)) {
      const m = /^(\d+\.?\d*|\.\d+)/.exec(src.slice(i));
      if (!m) throw new CalcError(`bad number at ${i}`);
      out.push({ t: 'num', v: Number(m[0]) });
      i += m[0].length;
    } else if (/[A-Za-z_]/.test(c)) {
      const m = /^[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z0-9_]+)?/.exec(src.slice(i))!;
      out.push({ t: 'id', v: m[0] });
      i += m[0].length;
    } else {
      const two = src.slice(i, i + 2);
      if (['>=', '<=', '==', '!='].includes(two)) {
        out.push({ t: 'op', v: two });
        i += 2;
      } else if ('+-*/%()<>,'.includes(c)) {
        out.push({ t: 'op', v: c });
        i++;
      } else throw new CalcError(`unexpected "${c}"`);
    }
  }
  return out;
}

const FN: Record<string, (...a: number[]) => number> = {
  min: Math.min,
  max: Math.max,
  ceil: Math.ceil,
  floor: Math.floor,
  round: Math.round,
  abs: Math.abs,
  sqrt: Math.sqrt,
};

/** Evaluate an expression; throws CalcError for anything it does not understand (unknown name, division by zero, ...). */
export function calc(src: string, scope: Scope): number {
  if (src.length > 300) throw new CalcError('expression too long');
  const toks = tokens(src);
  let p = 0;
  const peek = () => toks[p];
  const eat = (v?: string) => {
    const t = toks[p];
    if (!t || (v !== undefined && !(t.t === 'op' && t.v === v))) throw new CalcError(v ? `expected "${v}"` : 'unexpected end');
    p++;
    return t;
  };
  const isOp = (...vs: string[]) => peek()?.t === 'op' && vs.includes((peek() as { v: string }).v);
  function compare(): number {
    let a = sum();
    while (isOp('<', '>', '<=', '>=', '==', '!=')) {
      const op = (eat() as { v: string }).v;
      const b = sum();
      a = Number(op === '<' ? a < b : op === '>' ? a > b : op === '<=' ? a <= b : op === '>=' ? a >= b : op === '==' ? a === b : a !== b);
    }
    return a;
  }
  function sum(): number {
    let a = term();
    while (isOp('+', '-')) a = (eat() as { v: string }).v === '+' ? a + term() : a - term();
    return a;
  }
  function term(): number {
    let a = unary();
    while (isOp('*', '/', '%')) {
      const op = (eat() as { v: string }).v;
      const b = unary();
      if ((op === '/' || op === '%') && b === 0) throw new CalcError('division by zero');
      a = op === '*' ? a * b : op === '/' ? a / b : a % b;
    }
    return a;
  }
  function unary(): number {
    if (isOp('-')) {
      eat();
      return -unary();
    }
    if (isOp('+')) {
      eat();
      return unary();
    }
    return atom();
  }
  function atom(): number {
    const t = peek();
    if (!t) throw new CalcError('unexpected end');
    if (t.t === 'num') return (eat() as { v: number }).v;
    if (t.t === 'op' && t.v === '(') {
      eat('(');
      const v = compare();
      eat(')');
      return v;
    }
    if (t.t === 'id') {
      eat();
      if (isOp('(')) {
        eat('(');
        const args: number[] = [];
        // if(cond, a, b) evaluates both branches; fine for numbers
        if (!isOp(')')) do args.push(compare()); while (isOp(',') && eat(','));
        eat(')');
        if (t.v === 'if') return args[0] ? args[1] : args[2];
        const f = FN[t.v];
        if (!f) throw new CalcError(`unknown function ${t.v}`);
        return f(...args);
      }
      if (!(t.v in scope)) throw new CalcError(`unknown name ${t.v}`);
      return scope[t.v];
    }
    throw new CalcError(`unexpected "${(t as { v: string }).v}"`);
  }
  const v = compare();
  if (p < toks.length) throw new CalcError('unexpected input after the expression');
  if (!Number.isFinite(v)) throw new CalcError('not a number');
  return v;
}

/** Evaluate, or `fallback` when the expression is wrong (an editor shows the error elsewhere). */
export function calcOr(src: string, scope: Scope, fallback: number): number {
  try {
    return calc(src, scope);
  } catch {
    return fallback;
  }
}

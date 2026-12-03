import { useCallback, useEffect, useRef, useState, type RefObject } from 'react';
import type { Vec } from '../../model/types';
import { usePlumbUI, type PlumbViewport } from './plumbState';

const MIN_Z = 0.1;
const MAX_Z = 8;

/** Pan and zoom of a canvas: the viewport is kept per id (a plan or a panel), the wheel zooms, the fit button and zoom buttons work. */
export function useCanvasView(id: string | undefined, content: { w: number; h: number }, svgRef: RefObject<SVGSVGElement | null>, wrapRef: RefObject<HTMLDivElement | null>) {
  const stored = usePlumbUI((s) => (id ? s.viewports[id] : undefined));
  const vp: PlumbViewport = stored ?? { x: 0, y: 0, z: 1 };
  const vpRef = useRef(vp);
  vpRef.current = vp;
  const [size, setSize] = useState({ w: 0, h: 0 });
  const set = (v: PlumbViewport) => id && usePlumbUI.getState().setViewport(id, v);

  useEffect(() => {
    const el = wrapRef.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setSize({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    setSize({ w: el.clientWidth, h: el.clientHeight });
    return () => ro.disconnect();
  }, [id, wrapRef]);

  const contentRef = useRef(content);
  contentRef.current = content;
  const fit = useCallback(() => {
    if (!id || !size.w || !size.h) return;
    const c = contentRef.current;
    const pad = 24;
    const z = Math.min(MAX_Z, Math.max(MIN_Z, Math.min((size.w - 2 * pad) / c.w, (size.h - 2 * pad) / c.h)));
    usePlumbUI.getState().setViewport(id, { z, x: (size.w - c.w * z) / 2, y: (size.h - c.h * z) / 2 });
  }, [id, size]);

  useEffect(() => {
    if (id && !stored && size.w) fit();
  }, [id, stored, size.w, size.h, fit]);

  const zoomAt = useCallback(
    (cx: number, cy: number, factor: number) => {
      const r = svgRef.current?.getBoundingClientRect();
      if (!id || !r) return;
      const v = vpRef.current;
      const z = Math.min(MAX_Z, Math.max(MIN_Z, v.z * factor));
      const px = cx - r.left;
      const py = cy - r.top;
      usePlumbUI.getState().setViewport(id, { z, x: px - ((px - v.x) / v.z) * z, y: py - ((py - v.y) / v.z) * z });
    },
    [id, svgRef],
  );

  useEffect(() => {
    const onFit = () => fit();
    const onZoom = (e: Event) => {
      const r = svgRef.current?.getBoundingClientRect();
      if (r) zoomAt(r.left + r.width / 2, r.top + r.height / 2, (e as CustomEvent<number>).detail);
    };
    window.addEventListener('ec-fit', onFit);
    window.addEventListener('ec-zoom', onZoom);
    return () => {
      window.removeEventListener('ec-fit', onFit);
      window.removeEventListener('ec-zoom', onZoom);
    };
  }, [fit, zoomAt, svgRef]);

  useEffect(() => {
    const el = svgRef.current;
    if (!el) return;
    const onWheel = (e: WheelEvent) => {
      e.preventDefault();
      zoomAt(e.clientX, e.clientY, Math.exp(-e.deltaY * (e.ctrlKey ? 0.01 : 0.0016)));
    };
    el.addEventListener('wheel', onWheel, { passive: false });
    return () => el.removeEventListener('wheel', onWheel);
  }, [zoomAt, svgRef, id]);

  const toWorld = (cx: number, cy: number): Vec => {
    const r = svgRef.current!.getBoundingClientRect();
    const v = vpRef.current;
    return { x: (cx - r.left - v.x) / v.z, y: (cy - r.top - v.y) / v.z };
  };
  return { vp, vpRef, set, toWorld, size };
}

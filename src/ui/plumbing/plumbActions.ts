import { createPlumbPanel } from '../../model/plumbDevices';
import type { PlumbPanel, Project } from '../../model/types';

/** A new plumbing panel in the project. */
export function addPlumbPanel(project: Project, init: Partial<PlumbPanel> = {}): PlumbPanel {
  const list = (project.plumbingPanels ??= []);
  const p = createPlumbPanel(`Plumbing panel ${list.length + 1}`, { code: `WP${list.length + 1}`, ...init });
  list.push(p);
  return p;
}

import { useCallback } from 'react';
import * as THREE from 'three';
import type { Placed } from '../../model/geometry';
import { buildDeviceMesh } from '../../render3d/deviceModel';
import { Viewport3D } from '../view3d/Viewport3D';

/** A device as it will look in the 3D view: carved from its outlines, every face with its colour and shapes. Loaded lazily by the designer. */
export default function DevicePreview3D({ placed }: { placed: Placed }) {
  const build = useCallback(
    (redraw: () => void) => {
      const g = new THREE.Group();
      g.add(buildDeviceMesh(placed, '-X1', redraw));
      return g;
    },
    [placed],
  );
  return (
    <div className="dev-preview-3d">
      <Viewport3D build={build} preset="iso" />
    </div>
  );
}

// Stand-ins for the packages that screenshot-sample.ts imports, so the
// sample opens with a single diagnostic: the missing requireAuth.
declare module 'express' {
  export type Request = any;
  export type Response = any;
  export type NextFunction = (error?: unknown) => void;
  function express(): any;
  namespace express {
    function Router(): any;
  }
  export default express;
}

declare module 'zod' {
  export const z: any;
  export namespace z {
    type infer<T> = Record<string, unknown>;
  }
}

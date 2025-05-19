import { barelyServe } from "barely-a-dev-server";

await barelyServe({
  entryRoot: "src",
  devDomain: "dancehack.localhost",
  esbuildOptions: { sourceRoot: "src", external: ["fs"] },
});

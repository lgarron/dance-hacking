import { barelyServe } from "barely-a-dev-server";

await barelyServe({
  entryRoot: "src",
  outDir: "dist/garron.net/app/dance-hacker",
  dev: false,
  esbuildOptions: {
    sourceRoot: "src",
    external: ["fs"],
  },
});

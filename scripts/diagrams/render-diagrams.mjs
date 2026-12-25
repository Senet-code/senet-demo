import { execFileSync } from "node:child_process";
import { existsSync, mkdirSync, readdirSync, readFileSync, rmSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(__dirname, "..", "..");
const sourceDir = path.join(repoRoot, "architecture", "diagrams");
const outputDir = path.join(repoRoot, "assets", "diagrams");
const puppeteerConfig = path.join(__dirname, "puppeteer-config.json");
const mmdcBin = path.join(
  __dirname,
  "node_modules",
  ".bin",
  process.platform === "win32" ? "mmdc.cmd" : "mmdc"
);

if (!existsSync(mmdcBin)) {
  console.error(
    `Error: Mermaid CLI binary not found at ${mmdcBin}. Run "npm --prefix scripts/diagrams ci" first.`
  );
  process.exit(1);
}

if (!existsSync(sourceDir)) {
  console.error(`Error: Mermaid source directory not found: ${sourceDir}`);
  process.exit(1);
}

const mmdFiles = readdirSync(sourceDir)
  .filter((name) => name.endsWith(".mmd"))
  .sort();

if (mmdFiles.length === 0) {
  console.error(`Error: No .mmd files found in ${sourceDir}`);
  process.exit(1);
}

rmSync(outputDir, { recursive: true, force: true });
mkdirSync(outputDir, { recursive: true });

const candidateBrowsers = [
  process.env.PUPPETEER_EXECUTABLE_PATH,
  "/usr/bin/google-chrome",
  "/usr/bin/google-chrome-stable",
  "/usr/bin/chromium",
  "/usr/bin/chromium-browser",
].filter(Boolean);

const detectedBrowser = candidateBrowsers.find((candidate) => existsSync(candidate));
const childEnv = detectedBrowser
  ? { ...process.env, PUPPETEER_EXECUTABLE_PATH: detectedBrowser }
  : { ...process.env };

if (detectedBrowser) {
  console.log(`Using browser executable: ${detectedBrowser}`);
}

for (const fileName of mmdFiles) {
  const inputPath = path.join(sourceDir, fileName);
  const svgName = fileName.replace(/\.mmd$/, ".svg");
  const outputPath = path.join(outputDir, svgName);

  console.log(`Rendering ${path.relative(repoRoot, inputPath)} -> ${path.relative(repoRoot, outputPath)}`);

  try {
    execFileSync(
      mmdcBin,
      ["-i", inputPath, "-o", outputPath, "-p", puppeteerConfig],
      { stdio: "inherit", env: childEnv }
    );
  } catch (err) {
    console.error(`Failed to render Mermaid diagram: ${fileName}`);
    process.exit(1);
  }

  if (!existsSync(outputPath)) {
    console.error(`Error: Expected SVG output was not created: ${outputPath}`);
    process.exit(1);
  }

  const svgContent = readFileSync(outputPath, "utf8").trim();
  if (!svgContent.includes("<svg")) {
    console.error(`Error: Generated file does not contain valid SVG markup: ${outputPath}`);
    process.exit(1);
  }
}

console.log(`Successfully rendered ${mmdFiles.length} Mermaid diagram(s) to ${path.relative(repoRoot, outputDir)}/`);

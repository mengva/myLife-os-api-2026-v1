const { copyFileSync, mkdirSync } = require("node:fs");
const { join } = require("node:path");

const sourceDirectory = join(__dirname, "..", "src", "swaggers");
const targetDirectory = join(__dirname, "..", "dist", "swaggers");
const pages = ["error-page.html", "swagger-login.html"];

mkdirSync(targetDirectory, { recursive: true });
for (const page of pages) {
  copyFileSync(join(sourceDirectory, page), join(targetDirectory, page));
}

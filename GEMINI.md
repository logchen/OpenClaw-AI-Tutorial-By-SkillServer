# GEMINI.md - Project Context: Awesome OpenClaw Tutorial

## Project Overview
**Awesome OpenClaw Tutorial (一本书玩转OpenClaw：超级个体实战指南)** is a comprehensive, open-source Chinese guide for the OpenClaw AI agent framework. It is designed for "Super Individuals" to build personalized AI assistants, covering everything from installation and configuration to advanced automation and creative applications.

- **Type**: Documentation & Tutorial Project (Jekyll Site)
- **Content Scope**: ~418,000 words (15 chapters + 14 appendices + 1 safety guide).
- **Target Platform**: OpenClaw (specifically v2026.3.8 and later).
- **Key Technologies**: Jekyll (Cayman theme), Markdown, Shell scripting (for maintenance), Python (for utilities).

## Directory Structure
- `docs/`: Core tutorial chapters.
  - `01-basics/`: Introduction, installation, and quick start.
  - `02-core-features/`: File management, knowledge base, scheduling, and automation.
  - `03-advanced/`: Skills extension, multi-platform integration (Feishu/企微/钉钉), API integration, and security.
  - `04-practical-cases/`: Real-world scenarios for productivity, automation, and "一人公司" (solo entrepreneurship).
- `appendix/`: Reference materials (A-N) including command cheatsheets, FAQ, API comparisons, and config templates.
- `scripts/`: Maintenance and automation scripts for the documentation itself.
- `examples/`: Ready-to-use configuration files (`.json`) and automation scripts (`.sh`).
- `_layouts/`: Jekyll theme layouts (default.html).
- `_config.yml`: Jekyll site configuration.

## Maintenance & Development Workflows
The project uses various scripts to ensure content quality and consistency.

### 1. Content Validation & Formatting
- **Check Formatting**: `./scripts/check-format.sh` - Validates Markdown structure and style.
- **Fix Formatting**: `./scripts/fix-format.sh` - Automatically fixes common formatting issues.
- **Check Links**: `./scripts/check-links.sh` - Validates internal and external URLs.
- **Check Images**: `./scripts/check-images.sh` - Ensures all image references are valid.

### 2. Chapter & Structure Management
- **Renumber Chapters**: `./scripts/fix-all-chapter-numbering-final.sh` - Resets and aligns chapter/section numbers across the docs.
- **Update Search Index**: `./scripts/generate-search-index.sh` - Rebuilds the site's search functionality.

### 3. Export & Conversion
- **Markdown to DOCX**:
  - Individual files: `./scripts/md2docx.sh`
  - Single combined document: `./scripts/md2docx-single.sh`
  - *Requires `pandoc` to be installed.*

## Key Files for Reference
- `README.md`: Main entry point and project status.
- `LEARNING-PATH.md`: The recommended 7-day study plan.
- `IMPROVEMENTS-SUMMARY.md`: Recent major updates and content additions.
- `_config.yml`: Site settings and navigation structure.
- `appendix/H-config-templates.md`: Useful for generating new OpenClaw configuration examples.

## Guidelines for AI Interactions
- **Language**: All core documentation content is in **Chinese**. Maintain this unless specifically asked otherwise.
- **Formatting**: Adhere to GFM (GitHub Flavored Markdown). Use the scripts in `scripts/` to validate changes if necessary.
- **Conventions**: Chapters follow a `0x-name.md` naming convention within their respective part folders in `docs/`.
- **Scripts**: When asked to perform batch updates, prefer using or extending the existing `.sh` or `.py` scripts in the `scripts/` directory.
- **Images**: Most screenshots are referenced via relative paths to `docs/images/`.

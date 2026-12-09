# Storybook Kit

Tools for making picture books and photo books, from the paintings to the printed copy, with a library app to read them
in and worked examples. The tools run on your own computer, on your own files; the library keeps each family's books in
its own Google Drive.

| Repository | What it is |
|---|---|
| [svg-cartoon-kit](https://github.com/storybook-kit/svg-cartoon-kit) | Cartoon picture-book art made entirely in code: parameterised characters with poses and expressions, four 2D styles and a farmyard set, rendered by a pinned resvg so the same source always gives the same image. No image-generation model. |
| [storybook-3d-kit](https://github.com/storybook-kit/storybook-3d-kit) | 3D-looking picture-book art made entirely in code: characters, sets and light built from numpy arrays and rendered by Blender's Cycles on the CPU, with a record that reproduces each picture byte for byte on the same machine. No image-generation model. |
| [storybook-lettering](https://github.com/storybook-kit/storybook-lettering) | Sets a picture book's words on its paintings at a fixed size: line breaking, measuring with the book's own fonts in a browser, block layout and fit, and finding a painting's quiet areas for the words. |
| [photobook-preflight](https://github.com/storybook-kit/photobook-preflight) | Checks photo book files against a printer's published spec before you upload them: page and spread images, the print PDF, the covers, the page count, and how close text sits to the trim and the fold. Every rule cites the printer's own page. |
| [story-shelf](https://github.com/storybook-kit/story-shelf) | A family storybook library you can install: a warm bookshelf and a page-turning reader. Books stay in the owner's Google Drive; readers see only the books shared with them. [Try the demo](https://storybook-kit.github.io/story-shelf/), with sample books and no sign-in. |
| [sample-books](https://github.com/storybook-kit/sample-books) | Three invented picture books made with the kit, as worked examples: cast sheets, manuscripts, lettering and art editions, read in the [Story Shelf demo](https://storybook-kit.github.io/story-shelf/). |

Everything here is unofficial: none of it is affiliated with or endorsed by a printer or service it names.

## License

Each repository is licensed under the GNU Affero General Public License, version 3 only (AGPL-3.0-only); see its
LICENSE.

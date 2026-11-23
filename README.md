# erzhuoshao.github.io

Personal academic website of Erzhuo Shao. Built with Jekyll on the
[academic website template](https://github.com/sbryngelson/academic-website-template)
by S. H. Bryngelson (MIT license, see `LICENSE`; upgrade notes in `UPGRADING.md`).

## Where things are

| To change | Edit |
|---|---|
| Name, email, links, accent color, navigation | `_config.yml` |
| Home page text | `_pages/home.md` |
| Research page: one card per paper | `_data/research.yml` (figures in `images/research/`) |
| Publications | `assets/ref.bib` (working papers: `_data/working_papers.yml`) |
| Talks and posters | `_data/talks.yml` |
| News in the home page sidebar | `_data/news.yml` |
| Education, press | `_data/pi.yml`, `_data/press.yml`, `_pages/about.md` |
| Styles added for this site | `_sass/layouts/_custom.scss` |

## CV

`files/CV_Erzhuo_Shao.pdf` is built from the CV repository; the web version is the same
document without the phone number.

```bash
bash _cv/build.sh /path/to/Resume_ErzhuoShao_2025
```

## Preview on this computer

Needs Ruby 3.2 or newer (`brew install ruby`).

```bash
export PATH="/opt/homebrew/opt/ruby/bin:$PATH" LANG=en_US.UTF-8
bundle config set --local path vendor/bundle
bundle install
bundle exec jekyll serve --host 127.0.0.1 --port 4000
```

Then open <http://127.0.0.1:4000>.

## Branches and publishing

- `source` holds the Jekyll source. Edit here.
- `master` holds the built site (plain HTML and a `.nojekyll` file). GitHub Pages serves it as it is.

```bash
bash publish.sh
```

builds the site from `source`, commits the result to `master`, and pushes both branches.
Commit your changes on `source` first.

To let GitHub build the site instead: set **Settings > Pages > Source** to **GitHub Actions**,
make `source` the default branch, and turn on the push trigger in `.github/workflows/deploy.yml`.

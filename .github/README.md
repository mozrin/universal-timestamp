# Repository maintenance

The [contributor guide](CONTRIBUTING.md) explains how to submit changes.
The [style guide](STYLE_GUIDE.md) covers code and documentation. Use the
[security policy](SECURITY.md) for private reports.

## Wiki workflow

The [public guide](https://github.com/mozrin/universal_timestamp/wiki) has
its own Git history. From the repository root, check that `wiki/` is ignored
and absent before cloning it once.

```sh
git check-ignore -v wiki/Home.md
git clone https://github.com/mozrin/universal_timestamp.wiki.git wiki
git -C wiki status -sb
```

For an existing checkout, verify its remote and check for local edits before
updating. Use the wiki's default branch. Review the diff, verify examples
against the corresponding source revision and check the navigation and images
locally. Reconcile upstream changes before a normal push. Record both revisions
in the parent issue.

by-dolly

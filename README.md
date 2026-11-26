# zinit git plugin

> This is a minor change to @davidde's plugin to make `galias` work with zinit.

This plugin is a complete replacement for the default oh-my-zsh git plugin,
and provides quite a few useful aliases and functions.
The motivation to replace the default plugin stems from the fact
that it comes with some inconsistencies that make a few popular commands
rather unintuitive:

- `gcm='git checkout master'`: this is inconsistent with `gco='git checkout'`,
  and on top of that it steals what should be the shortcut for `git commit -m`.
- Similar issues with `git log`: half of the commands use `glg`, the other half
  `gl`, but `gl` by itself is `git pull` (!?), for which `gpl` would make more
  sense.
- ...

The efficiency of these shortcuts is kind of lost when you have to remember
different letters for the same subcommand depending on the parameter(s)
you're using ...

In this plugin, great care care is taken to make sure all aliases are the most
intuitive they can possibly be.
On top of that, quite a few extra functions are added.

## Installation

Install using [zinit](https://github.com/zdharma-continuum/zinit).

```zsh
zinit load "Grafcube/zinit-git"
```

## Aliases cheatsheet

| Alias     | Command                                                       |
| --------- | ------------------------------------------------------------- |
| g         | 'git'                                                         |
| ga        | 'git add'                                                     |
| gaa       | 'git add --all'                                               |
| gai       | 'git add --interactive'                                       |
| galias    | 'git_list_aliases'                                            |
| gam       | 'git commit --amend -m'                                       |
| gama      | 'git commit --amend -am'                                      |
| gan       | 'git commit --amend --no-edit'                                |
| gana      | 'git commit --amend --no-edit -a'                             |
| gap       | 'git add --patch'                                             |
| gb        | 'git branch'                                                  |
| gba       | 'git branch --all'                                            |
| gbd       | 'git branch --delete'                                         |
| gbdf      | 'git branch --delete --force'                                 |
| gbl       | 'git blame'                                                   |
| gbll      | 'git_blame_line'                                              |
| gbls      | 'git branch --all'                                            |
| gbs       | 'git bisect'                                                  |
| gbsb      | 'git bisect bad'                                              |
| gbsg      | 'git bisect good'                                             |
| gbsr      | 'git bisect reset'                                            |
| gbss      | 'git bisect start'                                            |
| gc        | 'git commit --verbose'                                        |
| gcam      | 'git commit -am'                                              |
| gcame     | 'git commit --allow-empty-message -am ""'                     |
| gcamg     | 'git commit --gpg-sign -am'                                   |
| gcams     | 'git commit --signoff -am'                                    |
| gcamu     | 'git commit -am "Update"'                                     |
| gcem      | 'git commit --allow-empty -m'                                 |
| gcf       | 'git config'                                                  |
| gcfg      | 'git config --global'                                         |
| gcfl      | 'git config --local'                                          |
| gcfls     | 'git config --list'                                           |
| gcl       | 'git_clone_and_cd'                                            |
| gcm       | 'git commit -m'                                               |
| gcmg      | 'git commit --gpg-sign -m'                                    |
| gcms      | 'git commit --signoff -m'                                     |
| gcnt      | 'git_count'                                                   |
| gco       | 'git checkout'                                                |
| gcob      | 'git checkout -b'                                             |
| gcobb     | 'git checkout -'                                              |
| gcoc      | 'git_checkout_child'                                          |
| gcod      | 'git checkout develop'                                        |
| gcof      | 'git checkout -f'                                             |
| gcom      | 'git checkout $(git_main_branch)'                             |
| gcop      | 'git_checkout_parent'                                         |
| gcp       | 'git cherry-pick'                                             |
| gcpa      | 'git cherry-pick --abort'                                     |
| gcpc      | 'git cherry-pick --continue'                                  |
| gcpq      | 'git cherry-pick --quit'                                      |
| gcps      | 'git cherry-pick --skip'                                      |
| gd        | 'git diff'                                                    |
| gds       | 'git diff --staged'                                           |
| gdst      | 'git diff stash@{0}'                                          |
| gdsth     | 'git diff stash@{0} HEAD'                                     |
| gdstp     | 'git diff stash@{0}^ stash@{0}'                               |
| gf        | 'git fetch'                                                   |
| gfo       | 'git fetch origin'                                            |
| gg        | 'git log --graph --all --date                                 |
| ggb       | 'gg --simplify-by-decoration'                                 |
| ggbo      | 'ggo --simplify-by-decoration'                                |
| ggo       | 'git log --graph --all --date                                 |
| gi        | 'git init'                                                    |
| gib       | 'git init --bare'                                             |
| gig       | 'git update-index --skip-worktree'                            |
| gug       | 'git update-index --no-skip-worktree'                         |
| glsig     | 'git ls-files -v                                              | grep ^S' |
| gl        | 'glog -10'                                                    |
| glf       | 'git_log_file'                                                |
| glo       | 'git log --date                                               |
| gloc      | 'git_locate_string'                                           |
| glog      | 'git log --reverse --name-status --date                       |
| glsb      | 'git branch --all'                                            |
| glsf      | 'git ls-files'                                                |
| glsr      | 'git remote -v'                                               |
| glss      | 'git config --file .gitmodules --name-only --get-regexp path' |
| glsst     | 'git stash list'                                              |
| glst      | 'git tag --list'                                              |
| gm        | 'git merge'                                                   |
| gmnff     | 'git merge --no-ff'                                           |
| gmom      | 'git merge origin/$(git_main_branch)'                         |
| gmsq      | 'git merge --squash'                                          |
| gmum      | 'git merge upstream/$(git_main_branch)'                       |
| gmv       | 'git mv'                                                      |
| gph       | 'git push'                                                    |
| gphd      | 'git push --delete'                                           |
| gphdo     | 'git push --delete origin'                                    |
| gphf      | 'git push --force-with-lease'                                 |
| gphff     | 'git push --force'                                            |
| gpht      | 'git push && git push --tags'                                 |
| gphu      | 'git push -u'                                                 |
| gphuo     | 'git push -u origin'                                          |
| gphuom    | 'git push -u origin main'                                     |
| gpl       | 'git pull'                                                    |
| gpla      | 'git pull --autostash'                                        |
| gplr      | 'git pull --rebase'                                           |
| gplrs     | 'git pull --recurse-submodules'                               |
| gr        | 'git reset'                                                   |
| grh       | 'git_reset_head --mixed'                                      |
| grhard    | 'git reset --hard'                                            |
| grhhard   | 'git_reset_head --hard'                                       |
| grhk      | 'git_reset_head --keep'                                       |
| grhs      | 'git_reset_head --soft'                                       |
| grk       | 'git reset --keep'                                            |
| grs       | 'git reset --soft'                                            |
| grb       | 'git rebase'                                                  |
| grbm      | 'git rebase $(git_main_branch)'                               |
| gre       | 'git restore'                                                 |
| grea      | 'git restore .'                                               |
| grem      | 'git remote'                                                  |
| grema     | 'git remote add'                                              |
| gremao    | 'git remote add origin'                                       |
| gremls    | 'git remote -v'                                               |
| gremrm    | 'git remote rm'                                               |
| gremrmo   | 'git remote rm origin'                                        |
| gremset   | 'git remote set-url'                                          |
| gremseto  | 'git remote set-url origin'                                   |
| gremsh    | 'git remote show'                                             |
| gremv     | 'git remote -v'                                               |
| grl       | 'git reflog'                                                  |
| grm       | 'git rm'                                                      |
| gs        | 'git status'                                                  |
| gsh       | 'git show'                                                    |
| gshsf     | 'git_show_stash_file'                                         |
| gss       | 'git_status_short'                                            |
| gst       | 'git stash'                                                   |
| gsta      | 'git stash apply'                                             |
| gstd      | 'git stash drop'                                              |
| gstls     | 'git stash list'                                              |
| gstph     | 'git stash push'                                              |
| gstpp     | 'git stash pop'                                               |
| gstshl    | 'git stash show -l'                                           |
| gstshp    | 'git stash show -p'                                           |
| gsub      | 'git submodule'                                               |
| gsuba     | 'git submodule add'                                           |
| gsubi     | 'git submodule update --init'                                 |
| gsubf     | 'git submodule foreach'                                       |
| gsubfpl   | 'git submodule foreach git pull'                              |
| gsubfplom | 'git submodule foreach git pull origin $(git_main_branch)'    |
| gsubs     | 'git submodule status'                                        |
| gsubu     | 'git submodule update --remote --merge'                       |
| gt        | 'git tag'                                                     |
| gtam      | 'git tag -am'                                                 |
| gtd       | 'git tag --delete'                                            |
| gtls      | 'git tag --list'                                              |
| gtsm      | 'git tag -sm'                                                 |
| gwta      | 'git worktree add'                                            |

> Dev note: Command to generate cheatsheet `./gen-cheatsheet.awk < git.plugin.zsh`

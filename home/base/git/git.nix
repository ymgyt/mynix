{ pkgs, ... }:
let
  email = "yamaguchi7073xtt@gmail.com";
in
{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      dark = true;
      navigate = true;
      line-numbers = true;
      hunk-header-style = "file line-number syntax";
    };
  };
  programs.git = {
    enable = true;
    # for git send-email
    package = pkgs.gitFull;
    signing.format = "openpgp";
    lfs.enable = true;
    settings = {
      user = {
        inherit email;
        name = "ymgyt";
      };

      branch = {
        sort = "-committerdate";
      };

      blame = {
        # これを指定すると常に探しにいき、見つからないとエラーになる
        # ignoreRevsFile = ".git-blame-ignore-revs";
      };

      column = {
        ui = "auto";
      };

      color = {
        ui = "auto";
      };

      commit = {
        verbose = true;
        # Add Signed-off-by: tag
        signoff = true;
      };

      core = {
        # https://docs.kernel.org/process/submitting-patches.html
        abbrev = "12";
      };

      credential = {
        helper = "cache --timeout=604800";
        # github.com は gh が keyring に持つ token を使う
        "https://github.com" = {
          helper = "!gh auth git-credential";
        };
      };

      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicPrefix = true;
        renames = true;
      };

      fetch = {
        prune = true;
        pruneTags = true;
      };

      init = {
        defaultBranch = "main";
      };

      pretty = {
        # https://docs.kernel.org/process/submitting-patches.html
        fixes = "Fixes: %h (\"%s\")";
      };

      push = {
        # remoteに同じbranch名でpushする
        # upstreamの設定を要求しない
        default = "current";
      };

      pull = {
        rebase = true;
      };

      tag = {
        sort = "version:refname";
      };

      sendemail = {
        smtpServer = "smtp.gmail.com";
        smtpServerPort = 587;
        smtpEncryption = "tls";
        smtpUser = email;
      };

      alias = {
        a = "add";
        b = "branch -vv";
        d = "diff";
        ds = "-c delta.side-by-side=true diff";
        s = "status";
        l = "log";
        t = "trim --delete local --delete 'merged:*' --delete 'remote:*'";
        w = "worktree";

        co = "checkout";
        cm = "commit";
      };
    };

    includes = [ { path = "~/.gitlocalconfig"; } ];
  };

  programs.gitui = {
    enable = true;
  };

  home.packages = with pkgs; [
    git-trim
    git-cliff
    git-graph
  ];
}

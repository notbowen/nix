{ ... }:
{
  programs.git = {
    enable = true;

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIqBVg4/biRCvybFD7fFzs3qYfkG7Rr/nPicOq2JzAIp contact@hubowen.dev";
      signByDefault = true;
    };

    settings = {
      user.name = "Hu Bowen";
      user.email = "contact@hubowen.dev";

      credential.helper = "osxkeychain";

      init.defaultBranch = "main";
      pull.rebase = false;

      gpg.format = "ssh";
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "github.com" = {
        HostName = "ssh.github.com";
        Port = 443;
      };
      "*" = {
        AddKeysToAgent = "yes";
        UseKeychain = "yes";
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };
    };
  };
}

class OfLang < Formula
  desc "Command-line tool for the OpenFjord modeling language"
  homepage "https://github.com/openfjord/of-lang"
  url "https://github.com/openfjord/of-lang/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "97346f8ba3a067c1c3629f6e86e0a36e1d2c059d0df10589b91c5b736656c897"
  license "Apache-2.0"
  head "https://github.com/openfjord/of-lang.git", branch: "main"

  depends_on "go" => :build

  # The web app of `of-lang ui`, which the binary embeds: the release of
  # openfjord/of-lang-ui that cli/internal/controller/internal/webapp/ui-version.txt
  # names in the tag above.
  resource "webapp" do
    url "https://github.com/openfjord/of-lang-ui/releases/download/v0.1.0/of-lang-ui_0.1.0.tar.gz"
    sha256 "1f13113dd913e7d84cdac9baef1854f5e10ac6a1c87d06727c82399e59bb1bcf"
  end

  def install
    resource("webapp").stage(buildpath/"cli/internal/controller/internal/webapp/dist/app")
    cd "cli" do
      system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/of-lang"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/of-lang --version")
    (testpath/"demo/package.of.yaml").write <<~YAML
      package: demo
      version: 0.1.0
      authors: [demo]
      rdfNamespace: https://example.com/demo#
    YAML
    (testpath/"demo/README.md").write "# Demo\n\nThe dishes of a menu.\n"
    (testpath/"demo/defs/dish.of.yaml").write <<~YAML
      Menu:
        is: Kind
        definition: The list of dishes that a restaurant serves.

      Dish:
        is: Kind
        definition: A meal that a restaurant serves, as its menu lists it.

      onMenu:
        is: Link
        from: Dish
        to: Menu
        reads: "Dish {from} is on Menu {to}"
        definition: The menu that lists the dish.
    YAML
    assert_equal "ok\n", shell_output("#{bin}/of-lang check #{testpath}/demo")
  end
end

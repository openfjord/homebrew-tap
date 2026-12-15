class OfLang < Formula
  desc "Command-line tool for the OpenFjord modeling language"
  homepage "https://github.com/openfjord/of-lang"
  url "https://github.com/openfjord/of-lang/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "e0781a50814c16f70d939718e7ae266584300d77c991028af45571e9d3bbd22d"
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
    (testpath/"demo/package.yaml").write <<~YAML
      package: demo
      version: 0.1.0
      authors: [demo]
      rdfNamespace: https://example.com/demo#
    YAML
    (testpath/"demo/README.md").write "# Demo\n\nThe dishes of a menu.\n"
    (testpath/"demo/defs/dish.of.yaml").write <<~YAML
      Dish:
        is: Kind
        definition: A dish on the menu.
    YAML
    assert_equal "ok\n", shell_output("#{bin}/of-lang check #{testpath}/demo")
  end
end

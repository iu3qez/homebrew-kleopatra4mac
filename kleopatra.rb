# typed: strict
# frozen_string_literal: true

class Kleopatra < Formula
  desc "Certificate manager and GUI for OpenPGP and CMS cryptography"
  homepage "https://apps.kde.org/kleopatra/"
  url "https://download.kde.org/stable/release-service/26.08.3/src/kleopatra-26.08.3.tar.xz"
  sha256 "6900d058f29fb395ea6e637f8d60557036bdad7e3dc387b39a80bfeab9ac38b4"
  license all_of: ["GPL-2.0-or-later", "LGPL-2.0-or-later"]

  keg_only "it ships private copies of the KDE Frameworks it needs"

  depends_on "bison" => :build
  depends_on "boost" => :build
  depends_on "cmake" => :build
  depends_on "extra-cmake-modules" => :build
  depends_on "ninja" => :build
  depends_on "pkgconf" => :build
  depends_on "gettext"
  depends_on "gnupg"
  depends_on "gpgmepp"
  depends_on "karchive"
  depends_on "ki18n"
  depends_on "libassuan"
  depends_on "libgpg-error"
  depends_on "libical"
  depends_on :macos
  depends_on "pinentry-mac"
  depends_on "qtbase"
  depends_on "qtsvg"
  # Libraries Kleopatra needs that Homebrew does not provide, in build order
  resource "qgpgme" do
    url "https://www.gnupg.org/ftp/gcrypt/qgpgme/qgpgme-2.2.0.tar.xz"
    sha256 "3c6290ff5bfeab981bb48b2951703761f1dbea640cb637beb3560d5fefb0e0b3"
  end

  resource "kdsingleapplication" do
    url "https://github.com/KDAB/KDSingleApplication/releases/download/v1.2.1/kdsingleapplication-1.2.1.tar.gz"
    sha256 "e3254ce9dc5ecf6d61ef83264bc61d486a307f0e3c9ed1bb2176f068cdbcbe09"
  end

  resource "kcoreaddons" do
    url "https://download.kde.org/stable/frameworks/6.32/kcoreaddons-6.32.0.tar.xz"
    sha256 "f7373a77afae97099de4359fba13987b46618ccb952f94ddc11c9d31277fe651"
  end

  resource "kconfig" do
    url "https://download.kde.org/stable/frameworks/6.32/kconfig-6.32.0.tar.xz"
    sha256 "5ec91eeb6b02db8a8c2e31e3ffdd85165bfa815729a45ca11922369098fd3fcf"
  end

  resource "kwidgetsaddons" do
    url "https://download.kde.org/stable/frameworks/6.32/kwidgetsaddons-6.32.0.tar.xz"
    sha256 "53b2f5a65df51be4c15ed14c936aad480ab3e3425a4ea6ed95897ee48e173de9"
  end

  resource "kcodecs" do
    url "https://download.kde.org/stable/frameworks/6.32/kcodecs-6.32.0.tar.xz"
    sha256 "2fc1ab6900df8488fe69811fde58ab37c7c6fdf6c1f1b32a01c20f3b3d9f6d9c"
  end

  resource "kguiaddons" do
    url "https://download.kde.org/stable/frameworks/6.32/kguiaddons-6.32.0.tar.xz"
    sha256 "ea1bf879d181e498d1786451234a0e58827f35cfb4c667661412cd551741e81a"
  end

  resource "kcolorscheme" do
    url "https://download.kde.org/stable/frameworks/6.32/kcolorscheme-6.32.0.tar.xz"
    sha256 "235c73afa46669c41cbe2e3a14c5a6ae1f8ad8cbb386b3f65261f65449d2b915"
  end

  resource "kcompletion" do
    url "https://download.kde.org/stable/frameworks/6.32/kcompletion-6.32.0.tar.xz"
    sha256 "1ec8c0f952af1b18b07c30265610c220acadf429ef1a16558d2c64679b93dcc7"
  end

  resource "kitemviews" do
    url "https://download.kde.org/stable/frameworks/6.32/kitemviews-6.32.0.tar.xz"
    sha256 "fcd869d9e7cea6e296ae0240a6fab07f31762afcc3f427381db703f9fddaef28"
  end

  resource "kitemmodels" do
    url "https://download.kde.org/stable/frameworks/6.32/kitemmodels-6.32.0.tar.xz"
    sha256 "3a280dbdfc0733ffc9607897109b70b57af89c81dfca534ab92efb948eab3179"
  end

  resource "kwindowsystem" do
    url "https://download.kde.org/stable/frameworks/6.32/kwindowsystem-6.32.0.tar.xz"
    sha256 "43a32eb940c740f5acc917ce24c4939ba08b9e08c26091dbb5577ad0ef74f3a0"
  end

  resource "kcrash" do
    url "https://download.kde.org/stable/frameworks/6.32/kcrash-6.32.0.tar.xz"
    sha256 "fe627df1797fa92a24e53a7f33de07111c7556070028d39f258035a0c3bdb5df"
  end

  resource "kdbusaddons" do
    url "https://download.kde.org/stable/frameworks/6.32/kdbusaddons-6.32.0.tar.xz"
    sha256 "84dd9e0775ccff18eb751f6a86ea909bf9eb4a95596baef097684b6646e33764"
  end

  resource "kconfigwidgets" do
    url "https://download.kde.org/stable/frameworks/6.32/kconfigwidgets-6.32.0.tar.xz"
    sha256 "9d7f60aec2c8153e944d0916852942abb7a28459146b1383f3c540e49dd3da8d"
  end

  resource "kservice" do
    url "https://download.kde.org/stable/frameworks/6.32/kservice-6.32.0.tar.xz"
    sha256 "495545ac7120305e3c13d5d1c7760c5607527db5816c6ceedf8c9a623b051e2e"
  end

  resource "knotifications" do
    url "https://download.kde.org/stable/frameworks/6.32/knotifications-6.32.0.tar.xz"
    sha256 "5da86674bfbe532427f2ea52c86e6d5220cdfb8d0fadb8cbec2ba53d48ec5be9"
  end

  resource "kjobwidgets" do
    url "https://download.kde.org/stable/frameworks/6.32/kjobwidgets-6.32.0.tar.xz"
    sha256 "98eaee2846181b82b357067db00ac65e3bcf02c11322bb636aa6021a6eb65dd2"
  end

  resource "kbookmarks" do
    url "https://download.kde.org/stable/frameworks/6.32/kbookmarks-6.32.0.tar.xz"
    sha256 "a796db0d6f91bd8795ef3319f85f75074d76be315119335c339cf37c1552a472"
  end

  resource "breeze-icons" do
    url "https://download.kde.org/stable/frameworks/6.32/breeze-icons-6.32.0.tar.xz"
    sha256 "3e14087f180ece104dbf9cb23f2c7140759b9dd7c35d8d9defdfcfdee538628f"
  end

  resource "kiconthemes" do
    url "https://download.kde.org/stable/frameworks/6.32/kiconthemes-6.32.0.tar.xz"
    sha256 "1bd4fe3246af5527c136afc650703e5231b8b2de32ca1eac48fa310adece8db8"
  end

  resource "solid" do
    url "https://download.kde.org/stable/frameworks/6.32/solid-6.32.0.tar.xz"
    sha256 "9620a6065403c5097fce0518abb7d4f038f4f11327e7ce94094ae9561bce0008"
  end

  resource "kxmlgui" do
    url "https://download.kde.org/stable/frameworks/6.32/kxmlgui-6.32.0.tar.xz"
    sha256 "3b9be65d4f30e372bc9b77321da5a31dec9fe997a946a6a8a03b64377856ab38"
  end

  resource "kio" do
    url "https://download.kde.org/stable/frameworks/6.32/kio-6.32.0.tar.xz"
    sha256 "d16d302a3db7a140703082f0a9a7c7127a5bff795c497f2ae7f8cbb53b100b59"
  end

  resource "kmime" do
    url "https://download.kde.org/stable/frameworks/6.32/kmime-6.32.0.tar.xz"
    sha256 "390870842f4b6afeab01a0f76b63e22f0b97f788f8815d847a43d7a4f23e7941"
  end

  resource "kcalendarcore" do
    url "https://download.kde.org/stable/frameworks/6.32/kcalendarcore-6.32.0.tar.xz"
    sha256 "65c7b0111140833a0a54cbbc303890e03d3d91469ace4e272e1b76aa2135dba7"
  end

  resource "kmbox" do
    url "https://download.kde.org/stable/release-service/26.08.3/src/kmbox-26.08.3.tar.xz"
    sha256 "b897e2c360b2b2e0d34ab196cef4c9e840920e6001df73538fa05407c4270bad"
  end

  resource "libkleo" do
    url "https://download.kde.org/stable/release-service/26.08.3/src/libkleo-26.08.3.tar.xz"
    sha256 "cd95679340af60bdbba0139c039dca4b5a334c03180dbaf7ba520e3d514cb7a7"
  end

  resource "mimetreeparser" do
    url "https://download.kde.org/stable/release-service/26.08.3/src/mimetreeparser-26.08.3.tar.xz"
    sha256 "dc98b618ee66ba38a519be421793a752bae1252acfce9e0389e7d0668a9fa13d"
  end

  def install
    # macOS integration (native look, menus, dialogs, About panel), shipped in this tap
    # under patches/ so they are versioned together with the formula
    Pathname(__dir__).glob("patches/*.patch").sort.each do |p|
      system "patch", "-g", "0", "-f", "-p1", "-i", p
    end

    args = std_cmake_args + %W[
      -DCMAKE_PREFIX_PATH=#{prefix};#{HOMEBREW_PREFIX}
      -DCMAKE_INSTALL_RPATH=#{opt_lib};#{HOMEBREW_PREFIX}/lib
      -DKDE_INSTALL_BUNDLEDIR=#{prefix}/Applications/KDE
      -DBUILD_TESTING=OFF
      -DBUILD_QCH=OFF
      -DBUILD_PYTHON_BINDINGS=OFF
      -DBUILD_DESIGNERPLUGIN=OFF
      -DQT_MAJOR_VERSION=6
    ]
    extra_args = {
      "qgpgme"              => %w[-DBUILD_WITH_QT5=OFF -DBUILD_WITH_QT6=ON],
      "kdsingleapplication" => %w[-DKDSingleApplication_QT6=ON -DKDSingleApplication_EXAMPLES=OFF
                                  -DKDSingleApplication_TESTS=OFF],
      "kguiaddons"          => %w[-DWITH_WAYLAND=OFF -DWITH_X11=OFF],
      "kwindowsystem"       => %w[-DKWINDOWSYSTEM_WAYLAND=OFF -DKWINDOWSYSTEM_X11=OFF],
      "breeze-icons"        => %w[-DWITH_ICON_GENERATION=OFF -DSKIP_INSTALL_ICONS=ON],
      "solid"               => %W[-DBISON_EXECUTABLE=#{formula_opt_bin("bison")}/bison
                                  -DCMAKE_DISABLE_FIND_PACKAGE_IMobileDevice=ON
                                  -DCMAKE_DISABLE_FIND_PACKAGE_PList=ON],
      "kio"                 => %w[-DUSE_DBUS=OFF -DCMAKE_DISABLE_FIND_PACKAGE_KF6DocTools=ON],
      "mimetreeparser"      => %w[-DCMAKE_DISABLE_FIND_PACKAGE_Qt6Quick=ON],
    }

    resources.each do |r|
      r.stage do
        system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", *args, *extra_args.fetch(r.name, [])
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
      end
    end

    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", *args, "-DCMAKE_DISABLE_FIND_PACKAGE_KF6DocTools=ON"
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  def caveats
    <<~EOS
      To start Kleopatra from Launchpad, Spotlight or the Dock, link it into /Applications:
        ln -sfn #{opt_prefix}/Applications/KDE/kleopatra.app /Applications/Kleopatra.app

      To enter passphrases in a native macOS dialog, select pinentry-mac in GnuPG:
        echo "pinentry-program #{formula_opt_bin("pinentry-mac")}/pinentry-mac" >> ~/.gnupg/gpg-agent.conf
        gpgconf --kill gpg-agent
    EOS
  end

  test do
    app = prefix/"Applications/KDE/kleopatra.app/Contents/MacOS/kleopatra"
    assert_predicate app, :executable?
    ENV["QT_QPA_PLATFORM"] = "offscreen"
    assert_match version.to_s, shell_output("#{app} --version")
  end
end

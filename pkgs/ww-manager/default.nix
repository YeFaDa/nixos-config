{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  typer,
  certifi,
  rich,
  typing-extensions,
  requests,
  prompt-toolkit,
  pythonOlder,
  testers,
}:

buildPythonPackage (finalAttrs: {
  pname = "ww-manager";
  version = "2.4.2";
  pyproject = true;

  disabled = pythonOlder "3.9";

  src = fetchFromGitHub {
    owner = "timetetng";
    repo = "wutheringwaves-cli-manager";
    tag = "v${finalAttrs.version}";
    hash = "sha256-aU66p3ZhGRWRQ88TlmsBzAqlu7tIg5PvZgK7wGL9/ok=";
  };

  build-system = [
    hatchling
  ];

  dependencies = [
    certifi
    requests
    rich
    typer
    typing-extensions
    prompt-toolkit
  ];

  # upstream ships no tests
  doCheck = false;

  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "ww --version";
  };

  pythonImportsCheck = [
    "ww_manager"
  ];

  meta = {
    description = "Wuthering Waves CLI Manager";
    homepage = "https://github.com/timetetng/wutheringwaves-cli-manager";
    changelog = "https://github.com/timetetng/wutheringwaves-cli-manager/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    #maintainers = [ lib.maintainers.yefada ];
    mainProgram = "ww";
  };
})

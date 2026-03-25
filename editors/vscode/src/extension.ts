import { existsSync } from "fs";
import { execFileSync } from "child_process";
import {
  workspace,
  window,
  commands,
  ExtensionContext,
  OutputChannel,
} from "vscode";
import {
  LanguageClient,
  LanguageClientOptions,
  ServerOptions,
  TransportKind,
} from "vscode-languageclient/node";

let client: LanguageClient | undefined;
let outputChannel: OutputChannel;

function resolveCommand(cmd: string): string | undefined {
  if (existsSync(cmd)) return cmd;
  try {
    const resolved = execFileSync("which", [cmd], { encoding: "utf8" }).trim();
    if (resolved) return resolved;
  } catch {
    // not found on PATH
  }
  return undefined;
}

export function activate(context: ExtensionContext): void {
  outputChannel = window.createOutputChannel("Vela");
  outputChannel.appendLine("Vela extension activated");

  const config = workspace.getConfiguration("vela");
  const lspEnabled = config.get<boolean>("lsp.enabled", true);

  if (lspEnabled) {
    startLanguageServer(context);
  } else {
    outputChannel.appendLine("LSP disabled by setting vela.lsp.enabled");
  }

  context.subscriptions.push(
    commands.registerCommand("vela.restartServer", async () => {
      if (client) {
        await client.stop();
        client = undefined;
      }
      startLanguageServer(context);
      window.showInformationMessage("Vela language server restarted");
    }),
  );

  context.subscriptions.push(
    commands.registerCommand("vela.runTests", () => {
      const editor = window.activeTextEditor;
      if (!editor || editor.document.languageId !== "vela") {
        window.showWarningMessage("Open a .vl file first");
        return;
      }
      const runConfig = workspace.getConfiguration("vela");
      const terminal =
        window.terminals.find((t) => t.name === "Vela Tests") ??
        window.createTerminal("Vela Tests");
      const filePath = editor.document.uri.fsPath;
      const velaPath = runConfig.get<string>("lsp.path", "vela");
      terminal.show();
      terminal.sendText(`"${velaPath}" test "${filePath}"`);
    }),
  );
}

function startLanguageServer(context: ExtensionContext): void {
  const config = workspace.getConfiguration("vela");
  const velaPath = config.get<string>("lsp.path", "vela");
  const velaArgs = config.get<string[]>("lsp.args", ["lsp"]);

  const resolved = resolveCommand(velaPath);
  if (!resolved) {
    outputChannel.appendLine(
      `Vela binary not found: "${velaPath}". Syntax highlighting active; LSP disabled.`,
    );
    outputChannel.appendLine(
      'Set "vela.lsp.path" in settings to the path of your vela binary.',
    );
    return;
  }

  const serverOptions: ServerOptions = {
    command: resolved,
    args: velaArgs,
    transport: TransportKind.stdio,
  };

  const clientOptions: LanguageClientOptions = {
    documentSelector: [{ scheme: "file", language: "vela" }],
    outputChannel,
    synchronize: {
      fileEvents: workspace.createFileSystemWatcher("**/*.vl"),
    },
  };

  client = new LanguageClient(
    "velaLanguageServer",
    "Vela Language Server",
    serverOptions,
    clientOptions,
  );

  outputChannel.appendLine(`Starting LSP: ${resolved} ${velaArgs.join(" ")}`);
  client.start().catch((err: Error) => {
    outputChannel.appendLine(`LSP failed to start: ${err.message}`);
    outputChannel.appendLine(
      "Syntax highlighting remains active. LSP features (completion, hover) unavailable.",
    );
  });

  context.subscriptions.push({
    dispose: () => {
      if (client) {
        client.stop();
      }
    },
  });
}

export function deactivate(): Promise<void> | undefined {
  if (client) {
    return client.stop();
  }
  return undefined;
}

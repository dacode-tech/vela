import * as path from "path";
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

export function activate(context: ExtensionContext): void {
  outputChannel = window.createOutputChannel("Vela");
  outputChannel.appendLine("Vela extension activated");

  const config = workspace.getConfiguration("vela");
  const lspEnabled = config.get<boolean>("lsp.enabled", true);

  if (lspEnabled) {
    startLanguageServer(context);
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
  const trace = config.get<string>("lsp.trace", "off");

  const serverOptions: ServerOptions = {
    command: velaPath,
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

  outputChannel.appendLine(`Starting LSP: ${velaPath} ${velaArgs.join(" ")}`);
  client.start().catch((err: Error) => {
    outputChannel.appendLine(`LSP failed to start: ${err.message}`);
    window.showErrorMessage(
      `Vela LSP failed: ${err.message}. Check "vela.lsp.path" setting.`,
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

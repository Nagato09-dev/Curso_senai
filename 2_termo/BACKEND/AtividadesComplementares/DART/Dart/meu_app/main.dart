import 'dart:math' as math;
import 'dart:ffi';
import 'dart:io';

import 'package:win32_gui/win32_gui.dart';

Future<void> main() async {
  final app = TaskFlow(width: 800, height: 650);

  await app.create();

  app.lista.sendMessage(EM_SETREADONLY, 1, 0);

  app.onDestroyed.listen((window) {
    exit(0);
  });

  app.show();

  await Window.runMessageLoopAsync();
}

class TaskFlow extends Window {
  static final mainWindowClass = WindowClass.custom(
    className: 'TaskFlowWindow',
    windowProc: Pointer.fromFunction<WNDPROC>(
      mainWindowProc,
      0,
    ),
    bgColor: RGB(245, 247, 250),
  );

  static int mainWindowProc(
    Pointer hwnd,
    int uMsg,
    int wParam,
    int lParam,
  ) {
    return WindowClass.windowProcDefault(
      hwnd,
      uMsg,
      wParam,
      lParam,
      mainWindowClass,
    );
  }

  final List<String> tarefas = [];

  late final RichEdit campoTarefa;
  late final RichEdit lista;

  late final Button adicionar;
  late final Button remover;
  late final Button limpar;
  late final Button sair;

  TaskFlow({
    super.width,
    super.height,
  }) : super(
          windowName: 'TaskFlow - Gerenciador de Tarefas',
          windowClass: mainWindowClass,
          windowStyles: WS_OVERLAPPEDWINDOW,
          defaultRepaint: false,
        ) {
    // Campo de entrada
    campoTarefa = RichEdit(
      parent: this,
      x: 25,
      y: 115,
      width: 520,
      height: 35,
      bgColor: RGB(255, 255, 255),
      defaultRepaint: true,
    );

    // Lista de tarefas
    lista = RichEdit(
      parent: this,
      x: 25,
      y: 220,
      width: 730,
      height: 290,
      bgColor: RGB(255, 255, 255),
      defaultRepaint: true,
    );

    // Botão adicionar
    adicionar = Button(
      parent: this,
      label: 'Adicionar',
      x: 560,
      y: 115,
      width: 150,
      height: 35,
      onCommand: (w, l) => adicionarTarefa(),
    );

    // Botão remover
    remover = Button(
      parent: this,
      label: 'Remover ultima',
      x: 25,
      y: 530,
      width: 160,
      height: 35,
      onCommand: (w, l) => removerTarefa(),
    );

    // Botão limpar
    limpar = Button(
      parent: this,
      label: 'Limpar tudo',
      x: 200,
      y: 530,
      width: 150,
      height: 35,
      onCommand: (w, l) => limparTarefas(),
    );

    // Botão sair
    sair = Button(
      parent: this,
      label: 'Sair',
      x: 600,
      y: 530,
      width: 150,
      height: 35,
      onCommand: (w, l) => fecharAplicativo(),
    );
  }

  // ADICIONAR TAREFA
  void adicionarTarefa() {
    final texto = campoTarefa.getWindowText().trim();

    if (texto.isEmpty) {
      showMessage(
        'Atenção',
        'Digite uma tarefa antes de adicionar.',
      );
      return;
    }

    tarefas.add(texto);

    campoTarefa.setWindowText('');

    atualizarLista();

    showMessage(
      'TaskFlow',
      'Tarefa adicionada com sucesso!',
    );
  }

  // REMOVER ÚLTIMA TAREFA
  void removerTarefa() {
    if (tarefas.isEmpty) {
      showMessage(
        'Atenção',
        'Não existem tarefas para remover.',
      );
      return;
    }

    tarefas.removeLast();

    atualizarLista();
  }

  // LIMPAR TODAS AS TAREFAS
  void limparTarefas() {
    if (tarefas.isEmpty) {
      showMessage(
        'Atenção',
        'A lista já está vazia.',
      );
      return;
    }

    final confirmar = showConfirmationDialog(
      'Confirmar limpeza',
      'Deseja realmente apagar todas as tarefas?',
    );

    if (confirmar) {
      tarefas.clear();
      atualizarLista();
    }
  }

  // ATUALIZAR LISTA
  void atualizarLista() {
    if (tarefas.isEmpty) {
      lista.setWindowText(
        'Nenhuma tarefa cadastrada.',
      );
    } else {
      final conteudo = tarefas
          .asMap()
          .entries
          .map((item) {
            return '${item.key + 1}. ${item.value}';
          })
          .join('\r\n\r\n');

      lista.setWindowText(conteudo);
    }

    requestRepaint();
  }

  // FECHAR APLICAÇÃO
  void fecharAplicativo() {
    final confirmar = showConfirmationDialog(
      'Sair do TaskFlow',
      'Deseja realmente fechar o aplicativo?',
    );

    if (confirmar) {
      destroy();
    }
  }

  // INTERFACE GRÁFICA
  @override
  void repaint(HWND hwnd, HDC hdc) {
    // Cabeçalho
    fillRect(
      hdc,
      RGB(30, 55, 90),
      rect: math.Rectangle<num>(0, 0, 780, 80),
    );

    // Título
    SetTextColor(hdc, RGB(255, 255, 255));

    drawText(
      hdc,
      'TASKFLOW',
      25,
      20,
    );

    drawText(
      hdc,
      'Gerenciador pessoal de tarefas',
      25,
      48,
    );

    // Conteúdo
    SetTextColor(hdc, RGB(35, 45, 60));

    drawText(
      hdc,
      'CADASTRAR NOVA TAREFA',
      25,
      90,
    );

    drawText(
      hdc,
      'Total de tarefas: ${tarefas.length}',
      25,
      165,
    );

    drawText(
      hdc,
      'MINHAS TAREFAS',
      25,
      185,
    );

    // Rodapé
    drawText(
      hdc,
      'TaskFlow - Desenvolvido com Dart puro e Win32',
      25,
      590,
    );
  }
}

import SwiftUI

struct ResultadoPassagemView: View {
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        NavigationStack {
            List(viewModel.passagensDisponiveis) { passagem in
                Button {
                    viewModel.passagemSelecionada = passagem
                } label: {
                    VStack(alignment: .leading, spacing: 10) {

                        Text(passagem.companhia)
                            .font(.headline)
                        
                        Text("\(passagem.origem) → \(passagem.destino)")
                            .font(.subheadline)
                        
                        Text(viewModel.tipoViagem)
                            .font(.caption)
                            .padding(4)
                            .background(viewModel.somenteIda ? Color.orange.opacity(0.2) : Color.green.opacity(0.2))
                            .cornerRadius(6)
                            .foregroundColor(.secondary)
                        
                        Divider()
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Partida: \(passagem.horarioPartida) • Chegada: \(passagem.horarioChegada)")
                            if let dataVolta = passagem.dataVolta, !viewModel.somenteIda {
                                Text("Volta em: \(dataVolta.formatted(date: .abbreviated, time: .omitted))")
                            }
                        }
                        .font(.caption)
                        .foregroundColor(.secondary)
                        
                        Divider()
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Passageiros: \(viewModel.textoPassageiros)")
                            Text("Valor unitário: \(viewModel.valorUnitario(passagem))")
                            Text("Valor total: \(viewModel.valorTotal(passagem))")
                                .bold()
                                .foregroundColor(.blue)
                        }
                        .font(.subheadline)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Passagens Disponíveis")
            
            .navigationDestination(
                isPresented: Binding<Bool>(
                    get: { viewModel.passagemSelecionada != nil },
                    set: { if !$0 { viewModel.passagemSelecionada = nil } })
            ) {
                if let passagem = viewModel.passagemSelecionada {
                    FormularioCompraView(viewModel: viewModel, passagem: passagem)
                }
            }
        }
    }
}

#Preview {
    let vm = ViewModel()
    vm.origem = "São Paulo (GRU)"
    vm.destino = "Rio de Janeiro (SDU)"
    vm.somenteIda = false
    vm.adultos = 2
    vm.criancas = 1
    vm.buscarPassagens()
    return ResultadoPassagemView(viewModel: vm)
}

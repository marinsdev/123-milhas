import SwiftUI

struct FormularioCompraView: View {
    @ObservedObject var viewModel: ViewModel
    let passagem: Passagem
    
    @State private var nome: String = ""
    @State private var idade: String = ""
    @State private var dataNascimento: Date = Date()
    @State private var mostrarAlertaErro = false
    @State private var mostrarAlertaSucesso = false
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Form {
            Section(header: Text("Informações do Passageiro")) {
                TextField("Nome completo", text: $nome)
                TextField("Idade", text: $idade)
                    .keyboardType(.numberPad)
                DatePicker("Data de nascimento",
                           selection: $dataNascimento,
                           displayedComponents: .date)
            }
            
            Section(header: Text("Resumo da Viagem")) {
                Text("\(passagem.origem) → \(passagem.destino)")
                    .font(.headline)
                Text("Companhia: \(passagem.companhia)")
                Text(viewModel.tipoViagem)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text("Partida: \(passagem.horarioPartida)  |  Chegada: \(passagem.horarioChegada)")
                    .font(.subheadline)
                
                if let dataVolta = passagem.dataVolta, !viewModel.somenteIda {
                    Text("Volta em: \(dataVolta.formatted(date: .abbreviated, time: .omitted))")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Divider()
                
                Text("Passageiros: \(viewModel.textoPassageiros)")
                Text("Preço unitário: \(viewModel.valorUnitario(passagem))")
                Text("Valor total: \(viewModel.valorTotal(passagem))")
                    .bold()
                    .foregroundColor(.blue)
            }
            
            Section {
                Button {
                    if nome.isEmpty || idade.isEmpty {
                        mostrarAlertaErro = true
                    } else {
                        mostrarAlertaSucesso = true
                    }
                } label: {
                    HStack {
                        Spacer()
                        Text("Comprar Passagem")
                            .bold()
                            .foregroundColor(.black)
                        Spacer()
                    }
                }
                .listRowBackground(Color.yellow.opacity(0.3))
            }
        }
        .navigationTitle("Finalizar Compra")
        
        .alert("Preencha todos os campos obrigatórios.", isPresented: $mostrarAlertaErro) {
            Button("OK", role: .cancel) { }
        }
        

        .alert("Compra concluída", isPresented: $mostrarAlertaSucesso) {
            Button("OK") {
                dismiss()
            }
        }
    }
}

#Preview {
    let vm = ViewModel()
    vm.adultos = 2
    vm.criancas = 1
    vm.passagemSelecionada = Passagem(
        origem: "São Paulo (GRU)",
        destino: "Rio de Janeiro (SDU)",
        dataIda: Date(),
        dataVolta: nil,
        companhia: "Azul Linhas Aéreas",
        horarioPartida: "09:30",
        horarioChegada: "11:00",
        preco: 3 * 250.0
    )
    
    return FormularioCompraView(viewModel: vm, passagem: vm.passagemSelecionada!)
}

import SwiftUI
import Combine

struct ContentView: View {
    
    @ObservedObject var viewModel: ViewModel
    @State private var mostrarResultados = false
    @State private var mostrarAlerta = false
    @State private var alertaMensagem = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .center) {
 
                header
                campoOrigem
                
                Toggle(isOn: $viewModel.somenteIda) {
                    Text("Somente ida")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 16)
                
                campoDestino
                calendario
                passageiro
                
                Spacer()

                Button(action: {
                    if let erro = viewModel.validarCampos() {
                        alertaMensagem = erro
                        mostrarAlerta = true
                    } else {
                        viewModel.buscarPassagens()
                        mostrarResultados = true
                    }
                }) {
                    Text("Buscar")
                        .foregroundColor(.black)
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 55)
                        .background(Color.yellow.opacity(0.3))
                        .cornerRadius(500)
                }
                .padding(.horizontal)
                .alert(alertaMensagem, isPresented: $mostrarAlerta) {
                    Button("OK", role: .cancel) { }
                }
            }
            .padding()
            .navigationDestination(isPresented: $mostrarResultados) {
                ResultadoPassagemView(viewModel: viewModel)
            }
        }
    }
    

    var header: some View {
        VStack {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
        }
    }
    
    var campoOrigem: some View {
        ZStack(alignment: .leading) {
            HStack {
                Image(systemName: "airplane.departure")
                    .foregroundColor(.gray)
                
                Menu {
                    ForEach(viewModel.cidades, id: \.self) { cidade in
                        Button(action: { viewModel.origem = cidade }) {
                            Text(cidade)
                        }
                    }
                } label: {
                    HStack {
                        Text(viewModel.origem.isEmpty ? "Selecione a origem" : viewModel.origem)
                            .foregroundColor(viewModel.origem.isEmpty ? .gray : .black)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 8)
                }
            }
            .padding(.horizontal, 12)
        }
        .frame(height: 65)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
        )
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.05), radius: 3, x: 0, y: 2)
        .padding()
    }

    var campoDestino: some View {
        ZStack(alignment: .leading) {
            HStack {
                Image(systemName: "airplane.arrival")
                    .foregroundColor(.gray)
                
                Menu {
                    ForEach(viewModel.cidades.filter { $0 != viewModel.origem }, id: \.self) { cidade in
                        Button(action: { viewModel.destino = cidade }) {
                            Text(cidade)
                        }
                    }
                } label: {
                    HStack {
                        Text(viewModel.destino.isEmpty ? "Selecione o destino" : viewModel.destino)
                            .foregroundColor(viewModel.destino.isEmpty ? .gray : .black)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 8)
                }
            }
            .padding(.horizontal, 12)
        }
        .frame(height: 65)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
        )
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.05), radius: 3, x: 0, y: 2)
        .padding()
    }
    
    var calendario: some View {
        VStack(spacing: 16) {
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Ida")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(EdgeInsets(top: 10, leading: 10, bottom: 0, trailing: 0))
                HStack {
                    Image(systemName: "calendar")
                        .foregroundColor(.gray)
                        .padding(.leading, 12)
                    DatePicker("", selection: $viewModel.dataIda, displayedComponents: .date)
                        .labelsHidden()
                        .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 8)
            }
            .padding(.horizontal, 16)
            .background(RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.4)))
            .background(Color.white)
            .cornerRadius(10)
            .shadow(color: Color.black.opacity(0.05), radius: 3)

         
            if !viewModel.somenteIda {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Volta")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(EdgeInsets(top: 10, leading: 10, bottom: 0, trailing: 0))
                    HStack {
                        Image(systemName: "calendar.badge.clock")
                            .foregroundColor(.gray)
                            .padding(.leading, 12)
                        DatePicker("", selection: $viewModel.dataVolta, in: viewModel.dataIda..., displayedComponents: .date)
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 8)
                }
                .padding(.horizontal, 16)
                .background(RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.4)))
                .background(Color.white)
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.05), radius: 3)
            }
        }
        .padding(.horizontal, 16)
    }
    
    var passageiro: some View {
        VStack(alignment: .leading) {
            VStack {
                HStack {
                    Text("Adultos: \(viewModel.adultos)")
                        .font(.subheadline)
                    Stepper("", value: $viewModel.adultos, in: 1...10)
                        .labelsHidden()
                }
                
                HStack {
                    Text("Crianças: \(viewModel.criancas)")
                        .font(.subheadline)
                    Stepper("", value: $viewModel.criancas, in: 0...5)
                        .labelsHidden()
                }
            }

            HStack(alignment: .top, spacing: 8) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Passageiros")
                        .foregroundColor(.secondary)
                    Text(viewModel.descricaoPassageiros.isEmpty ? "Selecione os passageiros" : viewModel.descricaoPassageiros)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            }
        }
        .frame(width: 350, height: 150)
        .background(RoundedRectangle(cornerRadius: 10)
            .stroke(Color.gray.opacity(0.4), lineWidth: 1))
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.05), radius: 3, x: 0, y: 2)
        .padding()
    }
}

#Preview {
    ContentView(viewModel: ViewModel())
}

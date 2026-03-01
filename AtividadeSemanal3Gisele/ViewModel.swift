import Foundation
import Combine

struct Passagem: Identifiable, Hashable {
    let id = UUID()
    var origem: String
    var destino: String
    var dataIda: Date
    var dataVolta: Date?
    var companhia: String
    var horarioPartida: String
    var horarioChegada: String
    var preco: Double
}

class ViewModel: ObservableObject {
    
    @Published var origem = ""
    @Published var destino = ""
    @Published var somenteIda = false
    @Published var dataIda = Date()
    @Published var dataVolta = Date().addingTimeInterval(86400)
    
    @Published var adultos: Int = 1
    @Published var criancas: Int = 0
    
    var totalPassageiros: Int {
        adultos + criancas
    }
    
    var descricaoPassageiros: String {
        var partes: [String] = []
        if adultos > 0 { partes.append("\(adultos) \(adultos == 1 ? "Adulto" : "Adultos")") }
        if criancas > 0 { partes.append("\(criancas) \(criancas == 1 ? "Criança" : "Crianças")") }
        return partes.joined(separator: ", ")
    }
    
    var textoPassageiros: String {
        "\(totalPassageiros) \(totalPassageiros == 1 ? "Passageiro" : "Passageiros")"
    }
    

    var tipoViagem: String {
        somenteIda ? "Somente ida" : "Ida e volta"
    }
    
    @Published var passagensDisponiveis: [Passagem] = []
    @Published var passagemSelecionada: Passagem?
    
    let cidades = [
        "São Paulo (GRU)",
        "Rio de Janeiro (SDU)",
        "Belo Horizonte (CNF)",
        "Curitiba (CWB)",
        "Salvador (SSA)",
        "Brasília (BSB)",
        "Fortaleza (FOR)",
        "Porto Alegre (POA)",
        "Recife (REC)",
        "Manaus (MAO)"
    ]
    
    
    func valorUnitario(_ passagem: Passagem) -> String {
        let unitario = passagem.preco / Double(totalPassageiros)
        return String(format: "R$ %.2f", unitario)
    }
    
    func valorTotal(_ passagem: Passagem) -> String {
        String(format: "R$ %.2f", passagem.preco)
    }
    
    func validarCampos() -> String? {
        if origem.isEmpty {
            return "Selecione a origem para continuar."
        }
        else if !somenteIda && destino.isEmpty {
            return "Selecione o destino para continuar."
        }
        else if origem == destino {
            return "Origem e destino não podem ser iguais."
        }
        return nil // Tudo certo
    }
    
    func buscarPassagens() {
        let basePassagens = [
            Passagem(
                origem: origem,
                destino: destino,
                dataIda: dataIda,
                dataVolta: somenteIda ? nil : dataVolta,
                companhia: "Azul Linhas Aéreas",
                horarioPartida: "08:45",
                horarioChegada: "09:55",
                preco: 279.90),
            
            Passagem(
                origem: origem,
                destino: destino,
                dataIda: dataIda,
                dataVolta: somenteIda ? nil : dataVolta,
                companhia: "Gol Linhas Aéreas",
                horarioPartida: "13:20",
                horarioChegada: "14:30",
                preco: 320.00),
            
            Passagem(
                origem: origem,
                destino: destino,
                dataIda: dataIda,
                dataVolta: somenteIda ? nil : dataVolta,
                companhia: "LATAM Airlines",
                horarioPartida: "19:00",
                horarioChegada: "20:40",
                preco: 299.50)
        ]
        
        passagensDisponiveis = basePassagens.map { base in
            var copia = base
            copia.preco *= Double(totalPassageiros)
            return copia
        }
    }
}

//
//  ProductsViewModel.swift
//  testingToday
//
//  Created by Ranadheer on 18/10/25.
//

import Foundation
import Combine



class ProductsViewModel: ObservableObject {
    
    @Published var product: [ProductsModel] = []
    @Published var errromessage: String? = nil
    
    @Published var cancellables = Set<AnyCancellable>()
    
    func getDataProduct()  {

        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            return
        }
            
        URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { result -> Data in
                guard let response = result.response  as? HTTPURLResponse,
                      (200...300).contains(response.statusCode) else {
                    throw URLError(.badServerResponse)
                      }
                return result.data
            }
            .decode(type: [ProductsModel].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    self?.errromessage = "Failed :\(error.localizedDescription)"
                }
            }, receiveValue: { [weak self] products in
                self?.product = products
            })
            .store(in: &cancellables)
            
            
    }
}

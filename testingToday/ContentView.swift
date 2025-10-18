//
//  ContentView.swift
//  testingToday
//
//  Created by Ranadheer on 18/10/25.
//

import SwiftUI

struct ContentView: View{
    
    @StateObject private var viewModel = ProductsViewModel()
    
    var body: some View {
        VStack {
            List(viewModel.product, id: \.id) { prod in
                HStack(alignment: .top) {
                    AsyncImage(url: URL(string:  prod.image)) {
                        image in
                        image
                            .image?.resizable()
                            .frame(width: 200, height: 200)
                    }
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(prod.title)
                        .font(.system(size: 14))
                        .lineLimit(2)
                    Text(prod.description)
                        .font(.system(size: 14))
                        .lineLimit(2)
                }
            }
            .onAppear {
                viewModel.getDataProduct()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

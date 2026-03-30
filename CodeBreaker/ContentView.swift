//
//  ContentView.swift
//  CodeBreaker
//
//  Created by Ethan Chen on 21/3/2026.
//

import SwiftUI


struct ContentView: View {
    var body: some View {
        VStack{
            pegs(colors: [.red, .green, .yellow, .purple])
            pegs(colors: [.red, .blue, .green, .black])
            pegs(colors: [.red, .green, .green, .yellow])
        }.padding()
    }
    
    func pegs(colors: Array<Color>) -> some View {
        HStack {
            ForEach(colors.indices, id: \.self) { index in
                // Circle().foregroundStyle(colors[index])
                RoundedRectangle(cornerRadius: 20)
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundColor(colors[index])
            }
            MatchMarker(matches: [.nomatch, .exact, .exact, .inexact])
        }
    }
}



#Preview {
    ContentView()
}

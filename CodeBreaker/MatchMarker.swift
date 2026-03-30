//
//  MatchMarker.swift
//  CodeBreaker
//
//  Created by Ethan Chen on 30/3/2026.
//

import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}


struct MatchMarker: View {
    // parameters here before body view
    var matches: [Match]
    
    var body: some View {
        HStack {
            VStack {
                Circle().fill(Color.green)
                Circle()
                    .strokeBorder(Color.primary, lineWidth: 3)
                    .aspectRatio(1, contentMode: .fit)
            }
            VStack {
                Circle()
                Circle().opacity(20)
            }
        }
    }
    

#Preview {
    MatchMarker()
}

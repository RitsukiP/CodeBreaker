//
//  MatchMarker.swift
//  CodeBreaker
//
//  Created by Ethan Chen on 30/3/2026.
//

import SwiftUI

// use enum to construct a data strcuture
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
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack {
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }
    
    // Draw the peg with number {peg}
    func matchMarker(peg: Int) -> some View {
        let exactCount: Int = matches.count(where: {match in match == .exact})
        let foundCount: Int = matches.count(where: {match in match != .nomatch})
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarker(matches: [.exact, .inexact, .nomatch])
}

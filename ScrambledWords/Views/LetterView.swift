//
//  LetterView.swift
//  ScrambledWords
//
//  Created by Victor Morral on 2/4/26.
//

import Foundation
import SwiftUI

struct LetterView: View {
    var letter: Letter

    var body: some View {
        Text(letter.text)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(Color.white)
            .frame(width: 30, height: 30)
            .background(Color.white.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

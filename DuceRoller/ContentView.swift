//
//  ContentView.swift
//  DuceRoller
//
//  Created by USER922-22 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var namberDot = 1
    @State private var namberDot2 = 1
    @State private var namberDot3 = 1
    @State private var total = 0
    var body: some View {
        VStack {
            Text("ทอยเต๋า")
                .font(.largeTitle)
                .bold()
                .padding()
            HStack{
                VStack {
                    Image(systemName: "die.face.\(namberDot)")
                        .font(.system(size: 100))
                    Button(action:{
                        
                        withAnimation{
                            namberDot = Int.random(in: 1...6)
                        }
                    },label:{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
                VStack {
                    Image(systemName: "die.face.\(namberDot2)")
                        .font(.system(size: 100))
                    Button(action:{
                        
                        withAnimation{
                            namberDot2 = Int.random(in: 1...6)
                        }
                        
                    },label:{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
                VStack {
                    Image(systemName: "die.face.\(namberDot3)")
                        .font(.system(size: 100))
                    Button(action:{
                        
                        withAnimation{
                            namberDot3 = Int.random(in: 1...6)
                        }
                        
                    },label:{
                        Text("Roll")
                    })
                    .buttonStyle(.bordered)
                }
            }
            let total = namberDot+namberDot2+namberDot3
            Text("\(total)")
                .font(.system(size: 70))
            Button(action: {
                namberDot = 1
                namberDot2 = 1
                namberDot3 = 1
            }, label: {
                Text("Reset")
                    .underline()
            })
            
        }
    }
}

#Preview {
    ContentView()
}

//
//  TestView.swift
//  POC-photos
//
//  Created by Vinicius Rodrigues de Castro on 02/06/26.
//

import SwiftUI

struct TestView: View {
    // Camera info.DS_Store.DS_Store
    @State private var images: [UIImage] = []
    @State private var cameraManager = CameraManager()
    
    // Timer info
    @State private var timerManager = TimerManager()
    
    func timeStep(idx: Int, array: [Int]) {
        if idx < array.count {
            let time = array[idx]
            timerManager.start(targetTime: time) {
                cameraManager.takePhoto()
                timeStep(idx: idx + 1, array: array)
            }
        }
    }
    
    var body: some View {
        VStack{
            ScrollView(.horizontal, showsIndicators: false) {
                HStack{
                    ForEach(images, id: \.self) { image in
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .containerRelativeFrame(.horizontal, count: 3, spacing: 10)
                    }
                }
            }
            Spacer()
            if timerManager.isRunning {
                Text("\(timerManager.targetTime - timerManager.timeElapsed)")
            }
            Button("Take Photo") {
                timeStep(idx: 0, array: Array(repeating: 3, count: 10))
            }
            .padding()
            .background(Color.blue)
            .foregroundStyle(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .containerRelativeFrame(.horizontal, count: 2, spacing: 10)
            .padding()
        }
        .onAppear { cameraManager.startSession() }
        .onDisappear { cameraManager.stopSession() }
        .onChange(of: cameraManager.capturedImage) {
            if let img = cameraManager.capturedImage {
                images.append(img)
            }
        }
    }
}

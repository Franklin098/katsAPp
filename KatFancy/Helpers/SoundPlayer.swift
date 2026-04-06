//
//  SoundPlayer.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import AVFoundation

class SoundPlayer {
    
    private var sounds: [String: AVAudioPlayer]
    private let soundExtension = "mp3"
    
    init(){
        sounds = [:]
    }
    
    func play(_ sound: Sound){
        if sounds[sound.rawValue] == nil {
            if let audioUrl = Bundle.main.url(forResource: sound.rawValue, withExtension: soundExtension) {
                try? sounds[sound.rawValue] = AVAudioPlayer.init(contentsOf: audioUrl)
            }
        }
        
        if let retrievedSound = sounds[sound.rawValue]{
            retrievedSound.play()
        }
    }
}

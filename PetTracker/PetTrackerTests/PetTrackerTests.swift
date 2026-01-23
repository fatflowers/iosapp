//
//  PetTrackerTests.swift
//  PetTrackerTests
//
//  Created by simon on 2026/1/22.
//

import Foundation
import Testing
@testable import PetTracker

struct PetTrackerTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    }

    @Test @MainActor func settingBirthDateMarksHasBirthDate() async throws {
        let viewModel = AddPetViewModel()
        #expect(viewModel.hasBirthDate == false)

        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        viewModel.birthDate = yesterday

        #expect(viewModel.hasBirthDate == true)
    }
}

struct ActivityAddFlowTests {
    @Test func targetForNoPetsIsNone() {
        let target = AddActivityFlow.target(for: [])

        switch target {
        case .none:
            #expect(true)
        case .single, .multiple:
            #expect(false)
        }
    }

    @Test func targetForSinglePetIsSingle() {
        let pet = Pet(name: "Mochi", species: "Cat")
        let target = AddActivityFlow.target(for: [pet])

        switch target {
        case .single(let selectedPet):
            #expect(selectedPet.name == pet.name)
        case .none, .multiple:
            #expect(false)
        }
    }

    @Test func targetForMultiplePetsIsMultiple() {
        let pets = [
            Pet(name: "Luna", species: "Dog"),
            Pet(name: "Kiwi", species: "Bird")
        ]
        let target = AddActivityFlow.target(for: pets)

        switch target {
        case .multiple:
            #expect(true)
        case .none, .single:
            #expect(false)
        }
    }
}

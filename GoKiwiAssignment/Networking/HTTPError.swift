//
//  HTTPError.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//


enum HTTPError: Error {
	case invalidResponse
	case unsuccessfulStatusCode(Int)
}

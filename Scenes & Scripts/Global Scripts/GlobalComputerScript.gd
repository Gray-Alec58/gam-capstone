extends Node

var reserach_window1
var research_window2
var rescue_window
var expand_window
var fundraise_window

func close_window() -> void:
	reserach_window1.visible = false
	research_window2.visible = false
	rescue_window.visible = false
	expand_window.visible = false
	fundraise_window.visible = false

func research1_visble() -> void:
	reserach_window1.visible = true
	research_window2.visible = false
	rescue_window.visible = false
	expand_window.visible = false
	fundraise_window.visible = false

func research2_visble() -> void:
	reserach_window1.visible = false
	research_window2.visible = true
	rescue_window.visible = false
	expand_window.visible = false
	fundraise_window.visible = false

func rescue_visble() -> void:
	reserach_window1.visible = false
	research_window2.visible = false
	rescue_window.visible = true
	expand_window.visible = false
	fundraise_window.visible = false

func expand_visble() -> void:
	reserach_window1.visible = false
	research_window2.visible = false
	rescue_window.visible = false
	expand_window.visible = true
	fundraise_window.visible = false

func fundraise_visble() -> void:
	reserach_window1.visible = false
	research_window2.visible = false
	rescue_window.visible = false
	expand_window.visible = false
	fundraise_window.visible = true

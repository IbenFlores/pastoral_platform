require "application_system_test_case"

class HelpCentersTest < ApplicationSystemTestCase
  setup do
    @help_center = help_centers(:one)
  end

  test "visiting the index" do
    visit help_centers_url
    assert_selector "h1", text: "Help centers"
  end

  test "should create help center" do
    visit help_centers_url
    click_on "New help center"

    fill_in "Address", with: @help_center.address
    fill_in "Description", with: @help_center.description
    fill_in "Latitude", with: @help_center.latitude
    fill_in "Longitude", with: @help_center.longitude
    fill_in "Name", with: @help_center.name
    fill_in "Needs", with: @help_center.needs
    fill_in "Phone", with: @help_center.phone
    click_on "Create Help center"

    assert_text "Help center was successfully created"
    click_on "Back"
  end

  test "should update Help center" do
    visit help_center_url(@help_center)
    click_on "Edit this help center", match: :first

    fill_in "Address", with: @help_center.address
    fill_in "Description", with: @help_center.description
    fill_in "Latitude", with: @help_center.latitude
    fill_in "Longitude", with: @help_center.longitude
    fill_in "Name", with: @help_center.name
    fill_in "Needs", with: @help_center.needs
    fill_in "Phone", with: @help_center.phone
    click_on "Update Help center"

    assert_text "Help center was successfully updated"
    click_on "Back"
  end

  test "should destroy Help center" do
    visit help_center_url(@help_center)
    click_on "Destroy this help center", match: :first

    assert_text "Help center was successfully destroyed"
  end
end

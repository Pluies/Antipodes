require 'spec_helper'

describe PlacesController do

  it "should render the index page" do
    get :index
    expect(response).to render_template("index")
  end

  it "should render address" do
    # Stubbed so that the specs don't depend on a live geocoding service
    result = double(:latitude => 40.4, :longitude => -3.7)
    allow(Geocoder).to receive(:search).with("test").and_return([result])
    get :geocode, :params => { :q => "test" }
    expect(response).to render_template("geocode")
  end

  it "should not render en empty request" do
    allow(Geocoder).to receive(:search).with("").and_return([])
    get :geocode, :params => { :q => "" }
    expect(response).not_to render_template("geocode")
    expect(response).to redirect_to("/")
  end

end

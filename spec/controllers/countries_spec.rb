require 'spec_helper'

describe CountriesController do

  it "should show a country" do
    get :show, :params => { :id => Country.first.id }
    expect(response).to render_template("show")
  end

  it "should show the antipodes of a country" do
    get :antipodes, :params => { :id => Country.first.id }
    expect(response).to render_template("antipodes")
  end

end


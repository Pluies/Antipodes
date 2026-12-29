require 'spec_helper'

describe "routes an address" do
	it "routes to the correct controller" do
		expect(:get => "/geocode?q=test").
			to route_to(
				:controller => "places",
				:action => "geocode",
				:q => "test"
		)
	end
end

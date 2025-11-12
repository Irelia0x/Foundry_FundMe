-include .env

build:; forge build
deploy-sepolia:
	forge script script/DeployFundme.s.sol:DeployFundme --rpc-url $(sepolia_rpc_url) --private-key $(sepolia_private_key) --broadcast --verify --etherscan-api-key $(etherscan_api_key) -vvvv
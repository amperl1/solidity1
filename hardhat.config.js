require("@nomicfoundation/hardhat-toolbox");

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.28",
  networks: {
    // ...
  },
  paths: {
    artifacts: './artifacts',
    sources: './src'
  },
  dependencies: {
    '@openzeppelin/contracts': '^5.4.0' // 使用你所需的版本
  }
};

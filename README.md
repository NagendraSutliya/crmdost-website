# Getting Started with Create React App

This project was bootstrapped with [Create React App](https://github.com/facebook/create-react-app).

## Available Scripts

In the project directory, you can run:

### `yarn add`

Install modules

### `yarn start`

Runs the app in the development mode.\



## https://tailwindui.com/ login
sahil.jain@technocompanion.com/Jain@12345


## API call sample
 `
 API.get({ route: `${endpoints.ORG_FRAMEWORK}` })
    .then((data) => {
      const list_data = data.data;
      setFrameworks(list_data);
    })
    .catch((data) => {
      toast.error(data?.response?.data?.message);
    })
    .finally(() => {
      setLoading(false);
    });
 `
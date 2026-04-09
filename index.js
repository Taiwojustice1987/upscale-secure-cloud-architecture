exports.handler = async (event) => {
    return {
        statusCode: 200,
        body: JSON.stringify("Secure Lambda is running 🚀")
    };
};
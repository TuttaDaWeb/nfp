import { useEffect, useState } from 'react'

function InvoicesUI(){
    const [message, setMessage] = useState('')
    const [error, setError] = useState('')
    const [isLoading, setLoading] = useState(true)

    useEffect(() => {
        const test = async () =>{ 
            try{
                const res = await fetch('http://localhost:3300/', {
                    method: 'GET',
                })

                if(!res.ok){
                    throw new Error(`Server error: ${res.status}`);
                }
                const data = await res.json()

                setMessage(data.res)
            } catch(err) {
                setError(err.message || "Something went wrong")
                setMessage('')
            } finally {
                setError(false)
            }
        }

        test()
    }, [])

    if(!isLoading){
        return <h2>Loading...</h2>
    }

    return (
        <>
        { error && <div className='err'>
            <h1>Error Message: {error}</h1>
        </div> }
        { message && <div className='msg'>
            <h1>Response: {message}</h1>
        </div> }
        </>
    )
}

export default InvoicesUI;
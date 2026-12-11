# Instant payment flow

An SCT Inst payment either settles or is rejected within seconds. The scheme sets a maximum execution time of ten seconds, counted from the time stamp the originator PSP puts on the payment.

This page follows one payment that settles in TIPS, from the moment the payer enters the payee's details to the moment the payee has the money.

## Sequence

```mermaid
sequenceDiagram
    accTitle: Instant payment flow through TIPS
    accDescr: Verification of Payee, then the credit transfer, then either settlement or rejection.
    autonumber
    actor Payer
    participant OPSP as Originator PSP
    participant TIPS
    participant BPSP as Beneficiary PSP
    actor Payee
    Payer->>OPSP: Payee name and IBAN
    OPSP->>BPSP: Verification of Payee request
    Note over OPSP,BPSP: Outside TIPS
    BPSP-->>OPSP: Match, close match or no match
    OPSP-->>Payer: Verification result
    Payer->>OPSP: Authorises the payment
    OPSP->>TIPS: pacs.008 credit transfer
    Note over TIPS: Validates the message and reserves<br/>the amount on the originator's account
    TIPS->>BPSP: pacs.008 forwarded
    alt Beneficiary PSP accepts
        BPSP->>TIPS: pacs.002 positive
        Note over TIPS: Settles: the reserved amount moves<br/>to the beneficiary PSP's account
        TIPS-->>OPSP: pacs.002 confirmation
        TIPS-->>BPSP: pacs.002 confirmation
        BPSP-->>Payee: Funds available
        OPSP-->>Payer: Payment executed
    else Beneficiary PSP rejects
        BPSP->>TIPS: pacs.002 negative (RJCT)
        Note over TIPS: Releases the reservation
        TIPS-->>OPSP: pacs.002 reject with reason code
        OPSP-->>Payer: Payment rejected
    end
```

## Steps

| Step | What happens | Message |
| ------ | ------------------------------------------------------ | ---------- |
| 1 to 5 | Verification of Payee: the originator PSP checks the payee's name against the IBAN with the beneficiary PSP and shows the result to the payer, who then authorises the payment or stops. | Outside TIPS |
| 6 | The originator PSP sends the credit transfer to TIPS, which validates it and reserves the amount on the originator PSP's account. | pacs.008 |
| 7 | TIPS forwards the credit transfer to the beneficiary PSP. | pacs.008 |
| 8 to 12 | The beneficiary PSP accepts. TIPS settles and confirms to both PSPs, and the payee has the funds. | pacs.002 |
| 13 to 15 | The beneficiary PSP rejects. TIPS releases the reservation and passes the reject, with its reason code, to the originator PSP. | pacs.002 |

## Reason codes you will see most often

| Code | Meaning | Next step for the originator PSP |
| ---- | ------------------------- | ---------------------------------------- |
| AC04 | The payee's account is closed. | Tell the payer, who needs new account details from the payee. |
| AB05 | The beneficiary PSP did not answer in time. | Tell the payer that the payment did not go through and can be tried again. |

## When no answer arrives

If the originator PSP receives no status for a payment, it can ask TIPS for one with a pacs.028 status request. It should not send the payment again until it knows the outcome of the first one, or the payee could receive the money twice.

## Verification of Payee

Since 9 October 2025, PSPs in the euro area must offer Verification of Payee before the payer authorises a euro credit transfer, instant or not. The check runs between the two PSPs and does not go through TIPS.

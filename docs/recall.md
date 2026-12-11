# Recall of a settled payment

Once an instant payment has settled, the originator PSP cannot reverse it on its own. It can ask the beneficiary PSP to return the money with a recall, and the beneficiary PSP decides whether to return it.

## Sequence

```mermaid
sequenceDiagram
    accTitle: Recall of a settled instant payment
    accDescr: The originator PSP sends a recall, and the beneficiary PSP returns the funds or refuses.
    autonumber
    participant OPSP as Originator PSP
    participant TIPS
    participant BPSP as Beneficiary PSP
    OPSP->>TIPS: camt.056 recall with reason code
    TIPS->>BPSP: camt.056 forwarded
    alt Beneficiary PSP agrees and the funds are available
        BPSP->>TIPS: pacs.004 payment return
        Note over TIPS: Settles the return
        TIPS-->>OPSP: pacs.004 forwarded
    else Beneficiary PSP refuses
        BPSP->>TIPS: camt.029 negative answer
        TIPS-->>OPSP: camt.029 forwarded
    end
```

## Reasons for a recall

The originator PSP can recall a payment on its own initiative for these reasons:

| Code | Reason |
| ---- | ------------------------------------------------ |
| DUPL | The payment was sent twice. |
| TECH | A technical problem produced an erroneous payment. |
| WITH | The buyer is exercising their right of withdrawal. |
| FRAD | The payment is suspected to be fraudulent. |

The payer can also ask for a recall, and then the reason codes are different:

| Code | Reason |
| ---- | ------------------------------------------------ |
| AC03 | The payer used the wrong IBAN. |
| AM09 | The payer sent the wrong amount. |
| CUST | The payer asks for the money back for another reason. |

A payer who withdraws from a purchase claims the refund from the merchant. If the payer asks for a recall anyway, the code is CUST.

The SCT Inst rulebook sets the deadlines for sending a recall and for answering it.

## What the payer should expect

A recall is a request. The beneficiary PSP may need the payee's consent before it returns the money, and the payee may refuse. The payer should hear from the originator PSP in either case.

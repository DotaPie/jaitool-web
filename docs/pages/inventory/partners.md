---
icon: app/lucide/partner
---

# Partners

Partners are the companies you buy from and the companies that make what you use: suppliers, manufacturers, or both.
**Partners** is in the sidebar.
You need **View only** on Partners to open it, **Create/Edit** to create, edit, duplicate and import, and **Create/Edit/Delete** to delete.

[![The Partners list, with each partner's role](../assets/screenshots/partners.png)](../assets/screenshots/partners.png)

## Roles { #roles }

Every partner has one **Role**:

| Role | Where the partner can be picked |
| --- | --- |
| **Supplier** | As a supplier: on an item blueprint's **Suppliers & Pricing** tab and as an invoice's **Supplier**. |
| **Manufacturer** | As a manufacturer: in the **Manufacturer** field of item blueprints and assemblies. |
| **Supplier & Manufacturer** | In both places. |

Any partner, whatever its role, can be the maintainer of a maintenance record.

!!! tip
    Pick the role when you create the partner, and use **Supplier & Manufacturer** for a company that is both.
    A role can't be taken away later while something still uses the partner in it (see [Changing the role](#role)).

## The list { #list }

The bar above the table counts partners by role:

| Button | What it shows |
| --- | --- |
| **Partners** | All partners. Click it to show the whole list again. |
| **Suppliers only** | Partners with the role Supplier. |
| **Manufacturers only** | Partners with the role Manufacturer. |
| **Suppliers & Manufacturers** | Partners with the role Supplier & Manufacturer. |

Click a role button to show only those partners, and click it again to go back.
The role counts follow the search and **Filter rows**, so each one tells you how many rows clicking it shows.
**Filtered** on the right is the number of rows the table shows now.

| Column | What it shows |
| --- | --- |
| **ID** | The partner's number, given when it is created. Always shown. |
| **Thumbnail** | The partner's picture. |
| **Name** | The partner's name. |
| **Role** | **Supplier**, **Manufacturer** or **Supplier & Manufacturer**. |
| **Created on**, **Created by** | When and by whom it was created. |
| **Edited on**, **Edited by** | When and by whom it was last changed. |
| Custom fields | One column per [custom field](custom-fields.md), hidden until you tick it in **Show columns**. |

The table has the usual controls, explained in [Tables](../basics/tables.md):

- **Search rows...** finds partners by name, note or custom field value.
- **Filter rows** narrows by **Role**, by **Created on** and **Edited on** date ranges, and by custom field values.
- **Show columns** picks the columns.
- **Import** reads new partners from a CSV file (see [Import](#import)).
- **Export filtered rows** downloads the rows that match as a CSV file.

On the right of the toolbar:

- **Edit custom fields** opens the custom fields every partner has (see [Custom fields](#custom-fields)).
- **Edit default thumbnail** sets the picture a new partner starts with (see [Records](../basics/records.md)).
- **New partner** opens the form for a new partner.

Click a row to open the partner.
Each row also has two buttons:

- :app-lucide-copy: **Duplicate** opens **New partner** filled in from this one.
- :app-lucide-trash: **Delete** deletes the partner.
  It is greyed out while the partner is in use (see [Deleting a partner](#delete)).

The list has no row selection and no bulk actions.

## New partner { #new }

1. Click **New partner**.
2. Type a **Name**.
3. Pick the **Role**.
4. Optionally pick a **Thumbnail**, write a **Note** and fill in the custom fields.
5. Click **Save**.

The new partner opens on its **Overview** tab.

| Field | What it does |
| --- | --- |
| **Name** * | The partner's name, up to 200 characters. It must be unique among partners, ignoring upper and lower case, and it cannot be an email address. |
| **Thumbnail** | A picture shown in tables and on the record. A new partner starts with the list's default thumbnail, if one is set. |
| **Role** | **Supplier**, **Manufacturer** or **Supplier & Manufacturer**. Starts at **Supplier**. Decides where the partner can be picked (see [Roles](#roles)). |
| **Note** | Free text, such as terms or contacts. Search finds it. |
| Custom fields | One field per custom field set with **Edit custom fields**. |

**Duplicate** fills the form with the name plus "(copy)", the thumbnail, the role and the note.
Custom fields start empty.

### Changing the role { #role }

You can widen a role at any time, for example from **Supplier** to **Supplier & Manufacturer**.
Taking a role away is refused while something still uses the partner in that role:

- Dropping the supplier role, while an item blueprint lists the partner as a supplier or an invoice names it: **Item blueprints or invoices still use it as a supplier. Remove it there first.**
- Dropping the manufacturer role, while an item blueprint or an assembly names it as manufacturer: **Item blueprints or assemblies still use it as a manufacturer. Remove it there first.**

## The partner record { #overview }

A partner has the record tabs every record has: **Overview**, **Edit**, **History**, **Gallery** and **Files**.
They work as described in [Records](../basics/records.md).

[![A partner's Overview tab, with its role, note and custom fields](../assets/screenshots/partner.png)](../assets/screenshots/partner.png)

The **Overview** tab shows the **Name**, **Role**, **Created on**, **Created by**, **Edited on**, **Edited by**, the **Note** and the custom fields, with the thumbnail beside them.
Its **Delete** and **Duplicate** buttons work as the row buttons do.

## Where partners are used { #used }

As a supplier (role **Supplier** or **Supplier & Manufacturer**):

- **Item blueprints**: the **Suppliers & Pricing** tab lists where you buy the blueprint, with a supplier code, a lead time and prices per quantity.
  See [Item blueprints](item-blueprints/index.md#suppliers).
- **Invoices**: every invoice has one **Supplier**.
  See [Invoices](invoices.md).
- The [Order list](order-list.md) and an assembly blueprint's **Available to build** tab read their suppliers and prices from the blueprints.

As a manufacturer (role **Manufacturer** or **Supplier & Manufacturer**):

- **Item blueprints**: the **Manufacturer** field.
  Items show their blueprint's manufacturer in a **Manufacturer** column.
- **Assemblies**: the **Manufacturer** field.
  See [Assemblies](assemblies.md).

As a maintainer (any role):

- **Maintenance**: a record's **Maintainer** can be a **Partner**, for work done by an outside company.
  See [Maintenance](maintenance.md).

Pickers list only the partners whose role fits.
A partner missing from a supplier or manufacturer picker usually has the other role.

## Deleting a partner { #delete }

You can delete a partner only while nothing uses it: no item blueprint lists it as a supplier or manufacturer, no invoice names it, no assembly names it as manufacturer and no maintenance record names it as maintainer.
Until then, **Delete** is greyed out in the list and on the record.

A deleted partner goes to [Restore deleted](trash.md), where an admin can bring it back.

## Custom fields { #custom-fields }

**Edit custom fields** opens the list of extra fields every partner has, such as your account number or how you order.
They appear on the form and the **Overview** tab, as hidden columns in the list, and in **Filter rows**.
See [Custom fields](custom-fields.md).

## Import { #import }

**Import** creates partners from a CSV file.
In the **Import** window, **Select template** picks what the file holds:

- **Partners**: one new partner per row.
- **Custom fields**: the custom field definitions of the list (see [Custom fields](custom-fields.md)).

The **Partners** template has these columns:

| Column | What it takes |
| --- | --- |
| `name` * | The partner's name. It must be unique. |
| `role` | `supplier`, `manufacturer` or `both`. Blank means `supplier`. |
| `note` | Free text. |
| `cf_...` | One column per custom field. A checkbox field takes true/false, a date field a date in the app's date format, a dropdown or radio field one of its options. |

The import only creates partners.
A row whose name is already taken is refused.
How files are read and how errors are reported is explained in [Import from CSV](../basics/import.md).

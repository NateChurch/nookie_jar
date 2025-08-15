# {{ cookiecutter.project_slug }} Data Dictionary

## Overview
This data dictionary documents the data structures, database schemas, API endpoints, and data flows used in the {{ cookiecutter.project_slug }} project.

## Database Schema

### Core Tables

#### users
**Description**: User account information and authentication data
| Column Name | Data Type | Length | Nullable | Primary Key | Description |
|-------------|-----------|---------|----------|-------------|-------------|
| user_id | int | - | No | Yes | Unique identifier for user |
| username | varchar | 50 | No | No | User login name |
| email | varchar | 255 | No | No | User email address |
| password_hash | varchar | 255 | No | No | Hashed password |
| first_name | varchar | 100 | Yes | No | User's first name |
| last_name | varchar | 100 | Yes | No | User's last name |
| created_at | datetime | - | No | No | Account creation timestamp |
| updated_at | datetime | - | No | No | Last update timestamp |
| is_active | bit | - | No | No | Account status flag |

**Indexes**:
- IX_users_username (unique)
- IX_users_email (unique)
- IX_users_created_at

#### sessions
**Description**: User session tracking and authentication tokens
| Column Name | Data Type | Length | Nullable | Primary Key | Description |
|-------------|-----------|---------|----------|-------------|-------------|
| session_id | varchar | 128 | No | Yes | Unique session identifier |
| user_id | int | - | No | No | Foreign key to users table |
| created_at | datetime | - | No | No | Session start time |
| expires_at | datetime | - | No | No | Session expiration time |
| ip_address | varchar | 45 | Yes | No | Client IP address |
| user_agent | varchar | 500 | Yes | No | Client browser info |

**Foreign Keys**:
- FK_sessions_user_id → users.user_id

#### audit_log
**Description**: System audit trail for tracking changes and activities
| Column Name | Data Type | Length | Nullable | Primary Key | Description |
|-------------|-----------|---------|----------|-------------|-------------|
| log_id | bigint | - | No | Yes | Unique log entry identifier |
| user_id | int | - | Yes | No | User who performed action |
| action | varchar | 100 | No | No | Action performed |
| entity_type | varchar | 50 | No | No | Type of entity affected |
| entity_id | varchar | 50 | Yes | No | ID of affected entity |
| old_values | text | - | Yes | No | Previous values (JSON) |
| new_values | text | - | Yes | No | New values (JSON) |
| timestamp | datetime | - | No | No | When action occurred |
| ip_address | varchar | 45 | Yes | No | Client IP address |

**Indexes**:
- IX_audit_log_user_id
- IX_audit_log_timestamp
- IX_audit_log_entity_type

## API Data Models

### User Model
```json
{
  "user_id": "integer",
  "username": "string (50 chars max)",
  "email": "string (255 chars max)",
  "first_name": "string (100 chars max, optional)",
  "last_name": "string (100 chars max, optional)",
  "created_at": "ISO 8601 datetime",
  "updated_at": "ISO 8601 datetime",
  "is_active": "boolean"
}
```

### Session Model
```json
{
  "session_id": "string (128 chars)",
  "user_id": "integer",
  "created_at": "ISO 8601 datetime",
  "expires_at": "ISO 8601 datetime",
  "ip_address": "string (45 chars max, optional)",
  "user_agent": "string (500 chars max, optional)"
}
```

### Error Response Model
```json
{
  "error": {
    "code": "string",
    "message": "string",
    "details": "object (optional)",
    "timestamp": "ISO 8601 datetime"
  }
}
```

## Configuration Variables

### Environment Variables
| Variable Name | Type | Required | Default | Description |
|---------------|------|----------|---------|-------------|
| PROCESS_NAME | string | Yes | {{ cookiecutter.project_slug }} | Application process name |
| LOG_LEVEL | string | No | INFO | Logging level (DEBUG, INFO, WARNING, ERROR) |
| ENVIRONMENT | string | No | production | Runtime environment (local, dev, test, production) |
| ADO_PAT | string | Yes | - | Azure DevOps Personal Access Token |
| ADO_USER | string | Yes | - | Azure DevOps username |
| AZURE_TENANT_ID | string | No | - | Azure tenant identifier |
| AZURE_SUBSCRIPTION_ID | string | No | - | Azure subscription identifier |
| AZURE_CLIENT_ID | string | No | - | Azure client application ID |
| AZURE_CLIENT_SECRET | string | No | - | Azure client secret |
| KEY_VAULT_URI | string | No | - | Azure Key Vault URI |
| AZURE_DATALAKE_URL | string | No | - | Azure Data Lake Storage URL |
| AZURE_DATALAKE_CONTAINER | string | No | test | Data Lake container name |
| AZURE_OPENAI_API_KEY | string | No | - | Azure OpenAI API key |
| ENDPOINT_URL | string | No | - | Azure OpenAI endpoint URL |
| DEPLOYMENT_NAME | string | No | - | Azure OpenAI deployment name |

### Database Configuration
| Variable Pattern | Type | Required | Description |
|------------------|------|----------|-------------|
| {PREFIX}_SERVER | string | Yes | Database server hostname |
| {PREFIX}_NAME | string | Yes | Database name |
| {PREFIX}_USERNAME | string | Yes | Database username |
| {PREFIX}_PASSWORD | string | Yes | Database password |
| {PREFIX}_TSC | string | No | Trust Server Certificate (Yes/No) |

## Data Validation Rules

### User Data
- **username**: 3-50 characters, alphanumeric and underscore only
- **email**: Valid email format, max 255 characters
- **password**: Minimum 8 characters, must contain uppercase, lowercase, number
- **names**: Max 100 characters, letters and spaces only

### Session Data
- **session_id**: 128-character hexadecimal string
- **expires_at**: Must be future datetime
- **ip_address**: Valid IPv4 or IPv6 format

## Data Flow Diagrams

### User Authentication Flow
```
Client → API Gateway → Auth Service → Database
                   ↓
              JWT Token ← Response
```

### Data Processing Pipeline
```
External Source → Ingestion Service → Data Lake → Processing Service → Database → API
```

## Security Considerations

### Sensitive Data
- **Passwords**: Always hashed using bcrypt
- **API Keys**: Stored in Azure Key Vault
- **Personal Information**: Encrypted at rest
- **Session Tokens**: Expire automatically

### Data Access Controls
- **Read Access**: Authenticated users only
- **Write Access**: Role-based permissions
- **Admin Access**: Multi-factor authentication required
- **Audit Logging**: All data modifications logged

## Performance Considerations

### Database Indexing
- Primary keys: Clustered indexes
- Foreign keys: Non-clustered indexes
- Search fields: Composite indexes where appropriate
- Audit table: Partitioned by date

### Caching Strategy
- User sessions: Redis cache (15-minute TTL)
- Configuration data: In-memory cache (1-hour TTL)
- API responses: CDN cache (5-minute TTL)

## Data Retention Policies

| Data Type | Retention Period | Archive Policy |
|-----------|------------------|----------------|
| User Data | 7 years after last login | Move to cold storage |
| Session Data | 30 days | Hard delete |
| Audit Logs | 10 years | Compress and archive |
| Performance Metrics | 1 year | Aggregate and summarize |

## Change Management

### Schema Changes
1. Create migration script
2. Test in development environment
3. Review with team
4. Deploy during maintenance window
5. Update documentation

### Data Model Updates
1. Version API endpoints
2. Maintain backward compatibility
3. Deprecate old versions gradually
4. Update client applications
5. Remove deprecated versions

---

**Last Updated**: {% now 'utc', '%Y-%m-%d' %}
**Version**: 1.0  
**Maintained By**: {{ cookiecutter.project_slug }} Development Team



# \# JobTrace — Fase 2: Modelo conceptual

# 

# \## 1. Objetivo

# 

# Diseñar el modelo conceptual de la base de datos de JobTrace, identificando las entidades, sus atributos, relaciones, cardinalidades y reglas de negocio.

# 

# \## 2. Entidades y atributos

# 

# \### USUARIO

# 

# Representa a cada usuario registrado en la aplicación.

# 

# | Atributo | Descripción |

# |---|---|

# | codUsuario | Identificador único del usuario. |

# | nombre | Nombre del usuario. |

# | correo | Correo electrónico del usuario. |

# | contraseña | Credencial de acceso del usuario. |

# | fechaRegistro | Fecha de registro en la aplicación. |

# 

# \### EMPRESA

# 

# Representa a cada empresa registrada dentro del catálogo individual de un usuario.

# 

# | Atributo | Descripción |

# |---|---|

# | codEmpresa | Identificador único de la empresa. |

# | nombre | Nombre de la empresa. |

# | sector | Sector profesional de la empresa. |

# | enlace | Enlace a la página web de la empresa. |

# 

# \### CANDIDATURA

# 

# Representa cada candidatura laboral registrada en la aplicación.

# 

# | Atributo | Descripción |

# |---|---|

# | codCandidatura | Identificador único de la candidatura. |

# | titulo | Título del puesto de trabajo. |

# | fechaAplicacion | Fecha de presentación de la candidatura. |

# | estadoCandidatura | Estado del proceso de selección. |

# | estadoOferta | Estado de disponibilidad de la oferta. |

# | enlace | Enlace al anuncio de empleo. |

# | notas | Anotaciones personales del usuario. |

# | fechaEntrevista | Fecha de la entrevista. |

# | horaEntrevista | Hora de la entrevista. |

# | portalEmpleo | Portal donde se publicó la oferta. |

# | ubicacion | Ubicación del puesto de trabajo. |

# | modalidad | Modalidad de trabajo. |

# 

# \## 3. Relaciones y cardinalidades

# 

# \### USUARIO — Registra — EMPRESA

# 

# \- Un usuario puede registrar cero o muchas empresas (0,N).

# \- Una empresa pertenece a un único usuario (1,1).

# 

# \### CANDIDATURA — Pertenece — EMPRESA

# 

# \- Una candidatura pertenece a una única empresa (1,1).

# \- Una empresa debe tener una o muchas candidaturas (1,N).

# 

# \## 4. Reglas de negocio

# 

# \- Cada usuario dispone de un catálogo individual de empresas.

# \- Una empresa no puede existir sin al menos una candidatura asociada.

# \- Las empresas se registran desde el formulario de creación de candidaturas.

# \- Si una empresa ya existe en el catálogo del usuario, se reutiliza su registro.

# \- Diferentes usuarios pueden registrar una misma empresa de forma independiente.

# \- Las candidaturas son privadas y únicamente accesibles por su propietario.

# \- La eliminación de una empresa implica la eliminación de todas sus candidaturas.

# \- La eliminación de la última candidatura de una empresa implica la eliminación de dicha empresa.

# \- La eliminación de un usuario implica la eliminación de sus empresas y candidaturas.

# 

# \## 5. Diagrama entidad-relación

# 

# !\[Diagrama entidad-relación de JobTrace](entidad-relacion.jpg)

# 

# \## 6. Revisión del modelo conceptual

# 

# Durante la fase de diseño lógico y normalización se identificó una dependencia transitiva entre los identificadores de candidatura, empresa y usuario.

# 

# Para eliminar esta dependencia y garantizar el cumplimiento de la tercera forma normal (3FN), se modificó la relación directa entre USUARIO y CANDIDATURA, estableciendo en su lugar una relación entre USUARIO y EMPRESA.

# 

# Esta modificación conserva las reglas de negocio originales, elimina redundancias y simplifica las restricciones de integridad.

# 

# \## 7. Resumen

# 

# \- Entidades: 3.

# \- Atributos: 21.

# \- Relaciones: 2.

# 

# Estado: completado y revisado.


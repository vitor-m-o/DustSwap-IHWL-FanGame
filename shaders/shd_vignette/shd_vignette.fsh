// Recebe a resolução da tela do GML
uniform vec2 u_resolution;

void main()
{
    // Calcula a posição do pixel na tela (vai de 0.0 a 1.0)
    vec2 uv = gl_FragCoord.xy / u_resolution.xy;
    
    // Define o centro da tela
    vec2 center = vec2(0.5, 0.5);
    
    // Distância do pixel até o centro
    float dist = distance(uv, center);
    
    // Calcula a vinheta. 
    // 0.35 é o tamanho da área clara no centro. 0.75 é onde o escuro fica no máximo.
    // Você pode brincar com esses números!
    float vignette = smoothstep(0.35, 0.75, dist);
    
    // Desenha tudo na cor preta (0.0, 0.0, 0.0), mas o Alpha (transparência) 
    // é controlado pela vinheta. O meio fica invisível e as bordas escuras.
    gl_FragColor = vec4(0.0, 0.0, 0.0, vignette);
}
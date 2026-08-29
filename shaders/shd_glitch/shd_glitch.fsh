varying vec2 v_vTexcoord;
varying vec4 v_vColour;

// Variável que vamos enviar do GML para controlar a força do efeito
uniform float u_distancia;

void main()
{
    // Coordenada original do pixel
    vec2 uv = v_vTexcoord;
    
    // Pegamos a cor de cada canal separadamente, mas deslocamos o UV do Vermelho e do Azul!
    // O canal Verde fica no lugar original.
    float vermelho = texture2D(gm_BaseTexture, vec2(uv.x - u_distancia, uv.y)).r;
    float verde    = texture2D(gm_BaseTexture, uv).g;
    float azul     = texture2D(gm_BaseTexture, vec2(uv.x + u_distancia, uv.y)).b;
    
    // O Alpha (transparência) pegamos da posição original para não bugar as bordas
    float alpha    = texture2D(gm_BaseTexture, uv).a;
    
    // Juntamos os canais separados de volta em um vec4 e aplicamos na tela
    gl_FragColor = v_vColour * vec4(vermelho, verde, azul, alpha);
}
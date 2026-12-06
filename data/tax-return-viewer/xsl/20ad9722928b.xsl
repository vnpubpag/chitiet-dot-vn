<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_PTHU_DK_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				
				<tr>
				        
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' "> X </xsl:if>]     
                         <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' "> X </xsl:if>]      
                       </td>  
				</tr>

				<tr>
					<td class="align-c">
						<b>[03]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[03a]</b> Lần đầu: [X]     <b>[03b] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[03a]</b> Lần đầu: [ ]     <b>[03b] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr/>
			</table>
			<br/>
			<table width="100%">
				<tr>
					<td colspan="3" style="width:100%;text-align:left">
						<b>[04]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> Mã số thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>  
				
						<b>[07]</b> Quận/huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>  
					
						<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				
				<tr>
					<td colspan="3">
						<b>[09]</b> Điện thoại: <xsl:value-of select="$tkchinh/NNT/dthoaiNNT"/>  
					
						<b>[10]</b> Fax: <xsl:value-of select="$tkchinh/NNT/faxNNT"/>  
					
						<b>[11]</b> E-mail: <xsl:value-of select="$tkchinh/NNT/emailNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[12]</b> Hợp đồng dầu khí lô: 
						<xsl:value-of select="$ttkthue/Header/ct12"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[13] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT13/donViDuocUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true' "> X </xsl:if>]:
								<xsl:if test="$tkchinh/Header/CT13/donViDuocUyQuyen = 'true' ">
									<xsl:value-of select="$tkchinh/Header/tenDonViDuocUyQuyen"/> 
								</xsl:if>
								<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true' ">
									<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
								</xsl:if>
							</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[14] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[15]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
							<b>[16]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
							<b>[17] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					
					<tr>
						<td colspan="3">
							<b>[18]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>  
						
							<b>[19]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>  
						
							<b>[20]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[21] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>  
						
						 <b>[22] </b> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				 </xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[13] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT13/donViDuocUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true' "> X </xsl:if>]:
								<xsl:if test="$tkchinh/Header/CT13/donViDuocUyQuyen = 'true' ">
									<xsl:value-of select="$tkchinh/Header/tenDonViDuocUyQuyen"/>
								</xsl:if>
								<xsl:if test="$tkchinh/Header/CT13/daiLyThue = 'true' "> </xsl:if>
							</b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[14] Mã số thuế: </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[15]</b> Địa chỉ: 
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[16]</b> Quận/Huyện:   
							<b>[17] </b>Tỉnh/Thành phố:
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[18]</b> Điện thoại:   
						
							<b>[19]</b> Fax:   
						
							<b>[20]</b> E-mail: 
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[21] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:    
						
						<b>[22] </b>Ngày:
						</td>
					</tr>
				</xsl:if>
				</table>
		</div>
		
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số  80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_01_PTHU_DK_TT80">
		<xsl:with-param name="mauTKhai" select="'01/PTHU-DK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Đơn vị tính</b></td>
						   <td class="align-c"><b>Giá trị</b></td>
						 </tr>
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Sản lượng dầu lãi được chia tạm tính</td>
							<td class="align-c">[23]</td>
							<td class="align-c">Thùng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Giá cơ sở của năm</td>
							<td class="align-c">[24]</td>
							<td class="align-c">USD/thùng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Giá bán dầu thô trung bình</td>
							<td class="align-c">[25]</td>
						   <td class="align-c">USD/thùng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">4</td>
							<td class="align-l">Xác định số phụ thu tạm tính:</td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-r"/>
   						  </tr>		
   						    <tr>
							<td class="align-c">4.1</td>
							<td class="align-l">Đối với dự án dầu khí khuyến khích đầu tư: [26] = 30%*{[25]–1,2*[24]}*[23]</td>
							<td class="align-c">[26]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
   						  </tr>		
   						  <tr>
							<td class="align-c">4.2</td>
							<td class="align-l">Đối với các dự án dầu khí không thuộc khoản 4.1:</td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-r"/>
   						  </tr>
   						   <tr>
							<td class="align-c"/>
							<td class="align-l">a) Trường hợp {1,2*[24]} &lt; [25] ≤ &lt;{1,5*[24]}: [27] = 50%*{[25]–1,2*[24]}*[23]</td>
							<td class="align-c">[27]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
   						  </tr>
   						  <tr>
							<td class="align-c"/>
							<td class="align-l">b) Trường hợp [25] &gt; {1,5*[24]}:</td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-r"/>
   						  </tr>
   						   <tr>
							<td class="align-c"/>
							<td class="align-l">- Phụ thu theo mức 50% [28] = 50%*{1,5*[24]–1,2*[24]}*[23]</td>
							<td class="align-c">[28]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
   						  </tr>
   						    <tr>
							<td class="align-c"/>
							<td class="align-l">- Phụ thu theo mức 60% [29] = 60%*{[25]–1,5*[24]}*[23]</td>
							<td class="align-c">[29]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
   						  </tr>
   						   <tr>
							<td class="align-c">5</td>
							<td class="align-l">Số phụ thu tạm tính phải nộp:</td>
							<td class="align-c">[30]</td>
							<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
   						  </tr>	
   						   <tr>
							<td class="align-c"/>
							<td class="align-l">a) Đối với trường hợp thuộc khoản 4.1: [30] = [26]</td>
							<td class="align-c"/>
							<td class="align-c"/>							
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30a)"/></td>
   						  </tr>	
   						     <tr>
							<td class="align-c"/>
							<td class="align-l">b) Đối với trường hợp thuộc điểm a khoản 4.2: 
[30] = [27]</td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30b)"/></td>
   						  </tr>	
   						     <tr>
							<td class="align-c"/>
							<td class="align-l">c) Đối với trường hợp thuộc điểm b khoản 4.2: 
[30] = [28]+[29]</td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30c)"/></td>
   						  </tr>
   						     <tr>
							<td class="align-c">6</td>
							<td class="align-l">Tỷ giá quy đổi</td>
							<td class="align-c">[31]</td>
							<td class="align-c">USD/VNĐ</td>							
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
   						  </tr>
   						  
   					</table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/> 
		<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu [23] do người nộp phụ thu tự xác định.</i></div>
				<div><i>        - Trường hợp dầu thô, condensate bán tại thị trường Việt Nam hoặc Chính phủ có quy định khác thì đồng tiền nộp phụ thu là đồng Việt Nam; tỷ giá quy đổi thực hiện theo quy định pháp luật về kế toán. </i></div>
<div id="sigDiv"/>
</td></tr>
</table>		
	</xsl:template>		
</xsl:stylesheet>
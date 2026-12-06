<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_KD_VSP_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
                    </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
				        
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' or $tkchinh/Header/LoaiDauKhi/ct01 = '1' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>]      
                       <b>  [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' or $tkchinh/Header/LoaiDauKhi/ct03 = '1'"> X </xsl:if>]  </td>  
				</tr>
				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ kết dư: từ ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/tuNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/tuNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/tuNgay,'yyyy')"/>
						đến ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/CT05/denNgay,'yyyy')"/>
					</td>
				</tr>
					<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[06]</b> Khai lần đầu: [X] <b>[07] </b>Khai bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[06]</b>Khai lần đầu: [ ] <b>[07] </b>Khai bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[08] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09] Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[10]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct10"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[11]</b> Mã số thuế hợp đồng dầu khí: <xsl:value-of select="$tkchinh/Header/ct11"/>
					</td>
					</tr>
				
				<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[12] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế [<xsl:if test="$tkchinh/Header/ct12/daiLyThue = 'true' or $tkchinh/Header/ct12/daiLyThue = '1' "> X </xsl:if>] hoặc đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/ct12/donViUyQuyen = 'true' or $tkchinh/Header/ct12/donViUyQuyen = '1' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/ct12/donViUyQuyen = 'true' or $tkchinh/Header/ct12/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/ct12/daiLyThue = 'true'  or $tkchinh/Header/ct12/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[13] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
							<b>[14] </b>Hợp đồng dịch vụ làm thủ tục về thuế hoặc hợp đồng uỷ quyền: Số <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						
						 Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
								</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[12] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế [<xsl:if test="$tkchinh/Header/ct12/daiLyThue = 'true' "> X </xsl:if>]    hoặc đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/ct12/donViUyQuyen = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/ct12/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tendonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/ct12/daiLyThue = 'true' "> </xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[13] Mã số thuế: </b>
									</td>
								</tr>
								<tr>
									<td>
										<b>[14] </b> Hợp đồng dịch vụ làm thủ tục về thuế hoặc hợp đồng uỷ quyền: Số 
                                    </td>
									<td colspan="2"> Ngày:
                                    </td>
								</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT89">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/ <br/>Ký điện tử/ Xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số  89/2026/TT-BTC ngày 30  tháng 06 năm 2026  của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_01_KD_VSP_TT89">
		<xsl:with-param name="mauTKhai" select="'01/KD-VSP'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã số</b></td>
						   <td class="align-c"><b>Đơn vị</b></td>
						   <td class="align-c"><b>Giá trị</b></td>
						 </tr>
						 <tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   <td class="align-c"><b>(4)</b></td>
						   <td class="align-c"><b>(5)</b></td>
						 </tr>
						
						  <tr>
							<td class="align-c">1</td>
							<td class="align-l">Số tiền kết dư của phần dầu thô, condensate để lại</td>
							<td class="align-c">[15]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
						  </tr> 
						  <tr>
							<td class="align-c">2</td>
							<td class="align-l">Số tiền kết dư của phần khí thiên nhiên để lại</td>
							<td class="align-c">[16]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
						  </tr>
					     <tr>
							<td class="align-c">3</td>
							<td class="align-l">Giá bình quân gia quyền của các lô dầu thô, condensate xuất bán trong kỳ kết dư</td>
							<td class="align-c">[17]</td>
						  <td class="align-c">USD/thùng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
   						  </tr>	
   						  <tr>
							<td class="align-c">4</td>
							<td class="align-l">Sản lượng dầu lãi từ tiền kết dư của phần dầu, condensate để lại [18] = [15]/[17]</td>
							<td class="align-c">[18]</td>
							<td class="align-c">Thùng</td>					
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
   						  </tr>		
   						    <tr>
							<td class="align-c">5</td>
							<td class="align-l">Giá dầu thô cơ sở</td>
							<td class="align-c">[19]</td>
							<td class="align-c">USD/thùng</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct19)"/></td>
   						  </tr>		
   						  <tr>
							<td class="align-c">6</td>
							<td class="align-l">Số phụ thu tạm tính phải nộp</td>
							<td class="align-c">[20]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">7</td>
							<td class="align-l">Thu nhập từ tiền kết dư phần dầu, condensate, để lại [21]=[15]-[20]</td>
							<td class="align-c">[21]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">8</td>
							<td class="align-l">Thuế suất thuế TNDN</td>
							<td class="align-c">[22]</td>
							<td class="align-c">%</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">9</td>
							<td class="align-l">Số thuế TNDN tạm tính phải nộp từ tiền kết dư phần dầu, condensate để lại [23] = [22]x[21]</td>
							<td class="align-c">[23]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
   						  </tr>
						  <tr>
							<td class="align-c">10</td>
							<td class="align-l">Số thuế TNDN tạm tính phải nộp từ tiền kết dư phần khí thiên nhiên để lại [24] = [22]x[16]</td>
							<td class="align-c">[24]</td>
							<td class="align-c">USD</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
   						  </tr>
   						 					
   					</table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_TT89"/> 
		<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu số [04]- Kỳ tính thuế là ngày, tháng, năm Hội đồng Liên doanh ra quyết nghị khoản tiền sử dụng không hết.</i></div>
				<div><i>         - Chỉ tiêu số [05]- Kỳ kết dư là khoảng thời gian Vietsovpetro xác định khoản tiền sử dụng không hết để báo cáo Hội đồng Liên doanh quyết nghị.</i></div>
</td></tr>
</table>		
	</xsl:template>		
</xsl:stylesheet>
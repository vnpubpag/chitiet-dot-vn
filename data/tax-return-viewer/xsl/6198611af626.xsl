<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_05_KK_TNCN_TT89">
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
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[07]</b> Xã/Phường/Đặc khu: <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>
					</td>
					<td colspan="2">
						<b>[08]</b> Tỉnh/thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[09]</b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[10]</b> Email: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[11] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12]</b> Mã số thuế: 
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[13]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  
                        </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[11] Tên tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[12]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[13]</b> Hợp đồng dịch vụ làm thủ tục về thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<tr>
					<td colspan="3"> 
						<b>[14]</b> Phân bổ thuế do có đơn vị hạch toán phụ thuộc tại địa bàn cấp tỉnh khác nơi có trụ sở chính: 
						<xsl:if test="$tkchinh/ct14= 'true'"> [X] 
						</xsl:if>
						<xsl:if test="$tkchinh/ct14= '1'"> [X] 
						</xsl:if>
						<xsl:if test="$tkchinh/ct14= 'false'"> [ ] 
						</xsl:if>
						<xsl:if test="$tkchinh/ct14= '0'"> [ ] 
						</xsl:if>
					</td>
				</tr>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày   15/6/2015 của Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_05_KK_TNCN_TT89">
		<xsl:with-param name="mauTKhai" select="'05/KK-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với tổ chức, cá nhân trả các khoản thu nhập từ tiền lương, tiền công)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>

					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Chỉ tiêu</b></td>
							<td class="align-c"><b>Mã chỉ tiêu</b></td>
							<td class="align-c"><b>Đơn vị tính</b></td>
							<td class="align-c"><b>Số người/Số tiền</b></td>
						</tr>
						<tr>
							<td class="align-c" rowspan="2"><b>1</b></td>
							<td><b>Tổng số người lao động:</b></td>
							<td class="align-c"><b>[15]</b></td>
							<td class="align-c">Người</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
							
						</tr>
						<tr>
							<td>Trong đó: Cá nhân cư trú có hợp đồng lao động</td>
							<td class="align-c"><b>[16]</b></td>
							<td class="align-c">Người</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>2</b></td>
							<td><b>Tổng số cá nhân đã khấu trừ thuế [17]=[18]+[19]</b></td>
							<td class="align-c"><b>[17]</b></td>
							<td class="align-c">Người</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
							
						</tr>
						<tr>
						   <td class="align-c">2.1</td>
							<td>Cá nhân cư trú</td>
							<td class="align-c"><b>[18]</b></td>
							<td class="align-c">Người</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">2.2</td>
							<td>Cá nhân không cư trú</td>
							<td class="align-c"><b>[19]</b></td>
							<td class="align-c">Người</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct19)"/></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>3</b></td>
							<td><b>Tổng thu nhập chịu thuế trả cho cá nhân [20]=[21]+[22]</b></td>
							<td class="align-c"><b>[20]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
							
						</tr>
						<tr>
						    <td class="align-c">3.1</td>
							<td>Cá nhân cư trú</td>
							<td class="align-c"><b>[21]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">3.2</td>
							<td>Cá nhân không cư trú</td>
							<td class="align-c"><b>[22]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>	
						</tr>
						<tr>
							<td class="align-c">3.3</td>
							<td>Trong đó: Tổng thu nhập chịu thuế từ tiền phí mua bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác của doanh nghiệp bảo hiểm không thành lập tại Việt Nam cho người lao động</td>
							<td class="align-c"><b>[23]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>	
						</tr>
						<tr>
							<td class="align-c"><b>4</b></td>
							<td><b>Tổng thu nhập được miễn trong kỳ [24]=[25]+[26]+[27]+[28]</b></td>
							<td class="align-c"><b>[24]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						</tr>
						<tr>
							<td class="align-c">4.1</td>
							<td>Theo quy định của Hợp đồng dầu khí</td>
							<td class="align-c"><b>[25]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
						</tr>
						<tr>
							<td class="align-c">4.2</td>
							<td>Từ thực hiện nhiệm vụ khoa học, công nghệ và đổi mới sáng tạo</td>
							<td class="align-c"><b>[26]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>	
						</tr>
						<tr>
							<td class="align-c">4.3</td>
							<td>Thu nhập của chuyên gia hỗ trợ khởi nghiệp sáng tạo theo quy định</td>
							<td class="align-c"><b>[27]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>	
						</tr>
						<tr>
							<td class="align-c">4.4</td>
							<td>Thu nhập được miễn khác</td>
							<td class="align-c"><b>[28]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
						</tr>
						<tr>
							<td class="align-c"><b>5</b></td>
							<td><b>Tổng thu nhập chịu thuế trả cho cá nhân thuộc diện phải khấu trừ thuế [29]=[30]+[31]</b></td>
							<td class="align-c"><b>[29]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>	
						</tr>
						<tr>
						    <td class="align-c">5.1</td>
							<td>Cá nhân cư trú</td>
							<td class="align-c"><b>[30]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">5.2</td>
							<td>Cá nhân không cư trú</td>
							<td class="align-c"><b>[31]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>	
						</tr>
						<tr>
						    <td class="align-c"><b>6</b></td>
							<td><b>Thu nhập tính thuế [32]=[33]+[34]</b></td>
							<td class="align-c"><b>[32]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
							
						</tr>
						<tr>
						    <td class="align-c">6.1</td>
							<td>Cá nhân cư trú</td>
							<td class="align-c"><b>[33]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct33)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">6.2</td>
							<td>Cá nhân không cư trú</td>
							<td class="align-c"><b>[34]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct34)"/></td>
							
						</tr>
						<tr>
						    <td class="align-c"><b>7</b></td>
							<td><b>Số thuế thu nhập cá nhân phải khấu trừ trong kỳ</b></td>
							<td class="align-c"><b>[35]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct35)"/></td>
							
						</tr>
						<tr>
						    <td class="align-c"><b>8</b></td>
							<td><b>Số thuế được miễn trong kỳ</b></td>
							<td class="align-c"><b>[36]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct36)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">8.1</td>
							<td>Tổng thu nhập của cá nhân là nhân lực công nghiệp công nghệ số chất lượng cao thuộc trường hợp được miễn thuế</td>
							<td class="align-c"><b>[37]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct37)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">8.2</td>
							<td>Số thuế được miễn của cá nhân là nhân lực công nghiệp công nghệ số chất lượng cao</td>
							<td class="align-c"><b>[38]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">8.3</td>
							<td>Tổng thu nhập của cá nhân là nhân lực công nghệ cao thuộc trường hợp được miễn thuế</td>
							<td class="align-c"><b>[39]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">8.4</td>
							<td>Số thuế được miễn của cá nhân là nhân lực công nghệ cao thực hiện hoạt động nghiên cứu và phát triển công nghệ cao hoặc công nghệ chiến lược</td>
							<td class="align-c"><b>[40]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">8.5</td>
							<td>Số thuế được miễn khác theo quy định</td>
							<td class="align-c"><b>[41]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
							
						</tr>
						<tr>
							<td class="align-c"><b>9</b></td>
							<td><b>Tổng số thuế thu nhập cá nhân đã khấu trừ [42]=[43]+[44]</b></td>
							<td class="align-c"><b>[42]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">9.1</td>
							<td>Cá nhân cư trú</td>
							<td class="align-c"><b>[43]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">9.2</td>
							<td>Cá nhân không cư trú</td>
							<td class="align-c"><b>[44]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct44)"/></td>
							
						</tr>
						<tr>
							<td class="align-c">9.3</td>
							<td>Trong đó: Tổng số thuế thu nhập cá nhân đã khấu trừ trên tiền phí mua bảo hiểm nhân thọ, bảo hiểm không bắt buộc khác của doanh nghiệp bảo hiểm không thành lập tại Việt Nam cho người lao động</td>
							<td class="align-c"><b>[45]</b></td>
							<td class="align-c">VNĐ</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct45)"/></td>
							
						</tr>
					</table>
		</div>	
		</div>
			<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	   
	 <xsl:call-template name="tkhaiFooter_TT89"/>
	 <div><b><u><i>Ghi chú: </i></u> </b></div>
		<div><i>- Tờ khai này chỉ áp dụng đối với tổ chức, cá nhân phát sinh trả thu nhập từ tiền lương, tiền công cho cá nhân trong quý, không phân biệt có phát sinh khấu trừ thuế hay không phát sinh khấu trừ thuế.</i></div>
		<div><i>- Chỉ tiêu [28]: Thu nhập được miễn thuế khác là các khoản thu nhập được miễn thuế thu nhập cá nhân theo quy định của pháp luật và các quy định khác do cơ quan nhà nước có thẩm quyền ban hành.</i></div>
		<div><i>- Chỉ tiêu [38], [40]: Số thuế được miễn đối với nhân lực công nghiệp công nghệ số chất lượng cao; công nghệ cao trong thời hạn 05 năm được xác định theo quy định tại Điều 41, Điều 42 Nghị định số 253/2026/NĐ-CP ngày 30/6/2026 của Chính phủ.</i></div>
<div id="sigDiv"/>
</td>
</tr>
</table>	 
	</xsl:template>		
</xsl:stylesheet>
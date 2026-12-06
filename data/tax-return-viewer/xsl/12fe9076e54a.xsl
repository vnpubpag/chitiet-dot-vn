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
	</xsl:template><xsl:template name="tkhaiHeader-02TAIN-DK">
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
				        
						<td class="align-c"><b>[01]</b> Dầu thô: [ <xsl:if test="$tkchinh/Header/LoaiDauKhi/ct01 = 'true' or $tkchinh/Header/LoaiDauKhi/ct01 = '1' "> X </xsl:if>]     
                       <b> [02]</b> Condensate: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct02 = 'true' or $tkchinh/Header/LoaiDauKhi/ct02 = '1' "> X </xsl:if>]      
                       <b>  [03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/Header/LoaiDauKhi/ct03 = 'true' or $tkchinh/Header/LoaiDauKhi/ct03 = '1'"> X </xsl:if>]  </td>  
				</tr>
				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế:<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[05]</b> Lần đầu: [x] <b>[06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[05]</b> Lần đầu: [ ] <b>[06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[07] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[08] Mã số thuế: </b>
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[10]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td colspan="2">
									<b>[11]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[12] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>  
								
									<b>[13] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>  
								
									<b>[14]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[15]</b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/Header/ct15"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[16] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' or $tkchinh/Header/CT16/donViUyQuyen = '1' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' or $tkchinh/Header/CT16/daiLyThue = '1' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' or $tkchinh/Header/CT16/donViUyQuyen = '1'">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/> 
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true'  or $tkchinh/Header/CT16/daiLyThue = '1' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[17] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>  
									
										<b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>  
									
										<b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số: <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> ngày <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd')"/>
									</td>
								</tr>
							</xsl:if>
						<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[16] Tên đơn vị được uỷ quyền [<xsl:if test="$tkchinh//Header/CT16/donViUyQuyen = 'true' "> X </xsl:if>] hoặc Đại lý thuế [<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' "> X </xsl:if>]:
                                            <xsl:if test="$tkchinh/Header/CT16/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/Header/tenDonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/Header/CT16/daiLyThue = 'true' "> </xsl:if>
										</b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[17] Mã số thuế: </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: 
                                    </td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[21]</b> Điện thoại:   
                                    
										<b>[22]</b> Fax:   
                                    
										<b>[23]</b> E-mail: 
                                    </td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:     
                                  
									 ngày
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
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
 <xsl:call-template name="tkhaiHeader-02TAIN-DK">
		<xsl:with-param name="mauTKhai" select="'02/TAIN-DK'"/>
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
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
					</tr>
					<tr>
						<td class="align-c"><b> I </b></td>
						<td><b>Số ngày khai thác dầu khí trong kỳ tính thuế</b></td>
						<td class="align-c"><b>[25]</b></td>
						<td class="align-c">Ngày</td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT25/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>II</b></td>
						<td><b>Sản lượng</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Sản lượng dầu khí chịu thuế tài nguyên kỳ tính thuế trước chuyển sang</td>
						<td class="align-c"><b>[26]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT26/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT26/giaTri)"/></td>
					</tr>
						<tr>
						<td class="align-c">2</td>
						<td>Sản lượng dầu khí chịu thuế tài nguyên trong kỳ tính thuế</td>
						<td class="align-c"><b>[27]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT27/ten_donvitinh)"/></td>
					    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT27/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Sản lượng dầu khí chịu thuế tài nguyên thực tế  bán trong kỳ tính thuế [28]=[28a]+[28b]</td>
						<td class="align-c"><b>[28]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT28/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT28/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3.1</td>
						<td> - Xuất khẩu</td>
						<td class="align-c"><b>[28a]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT28a/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT28a/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3.2</td>
						<td> - Tiêu thụ nội địa</td>
						<td class="align-c"><b>[28b]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT28b/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT28b/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Sản lượng dầu khí chịu thuế tài nguyên chuyển sang kỳ tính thuế sau [29]=[26]+[27]-[28]</td>
						<td class="align-c"><b>[29]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/CT29/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT29/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td>Sản lượng dầu khí chịu thuế tài nguyên bình quân/ngày trong kỳ tính thuế [30]=[27]/[25]</td>
						<td class="align-c"><b>[30]</b></td>
		                <td class="align-c"><xsl:value-of select="($tkchinh/CT30/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT30/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>III </b></td>
						<td><b>Tổng doanh thu xuất bán trong kỳ tính thuế</b></td>
						<td class="align-c"><b>[31]</b></td>
						<td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>IV</b></td>
						<td><b>Tỷ lệ thuế tài nguyên bằng dầu khí trong kỳ tính thuế</b></td>
						<td class="align-c"><b>[32]</b></td>
						<td class="align-c">%</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>V</b></td>
						<td><b>Thuế tài nguyên tính bằng dầu khí</b></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Thuế tài nguyên bằng dầu khí chưa bán kỳ tính thuế trước chuyển sang</td>
						<td class="align-c"><b>[33]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/CT33/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT33/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td>Thuế tài nguyên bằng dầu khí phải nộp trong kỳ tính thuế [34]=[27]x[32]</td>
						<td class="align-c"><b>[34]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/CT34/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT34/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td>Thuế tài nguyên bằng dầu khí bán trong kỳ tính thuế [35]=[33]+([28]-[26])x[32]</td>
						<td class="align-c"><b>[35]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/CT35/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT35/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td>Thuế tài nguyên bằng dầu khí chưa bán chuyển sang kỳ tính thuế sau [36]=[33]+[34]-[35]</td>
						<td class="align-c"><b>[36]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/CT36/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT36/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>VI</b></td>
						<td><b>Giá tính thuế tài nguyên trong kỳ tính thuế [37]=[31]/[28]</b></td>
						<td class="align-c"><b>[37]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/CT37/ten_donvitinh)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/CT37/giaTri)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>VII</b></td>
						<td><b>Số tiền thuế tài nguyên phải nộp trong kỳ tính thuế [38]=[39]+[40]</b></td>
						<td class="align-c"><b>[38]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct38)"/></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Số tiền thuế tài nguyên kỳ trước chuyển sang [39]=[33]x[37]</td>
						<td class="align-c"><b>[39]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct39)"/></td>
					</tr>
                    <tr>
						<td class="align-c">2</td>
						<td>Số tiền thuế tài nguyên phát sinh trong kỳ tính thuế [40]=([35]-[33])x [37]</td>
						<td class="align-c"><b>[40]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct40)"/></td>
					</tr>
					 <tr>
						<td class="align-c"><b>VIII</b></td>
						<td><b>Số tiền thuế tài nguyên tạm tính đã kê khai trong kỳ tính thuế</b></td>
						<td class="align-c"><b>[41]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct41)"/></td>
					</tr>
					 <tr>
						<td class="align-c"><b>IX</b></td>
						<td><b>Chênh lệch giữa số tiền phải nộp theo quyết toán với số đã kê khai trong kỳ tính thuế [42]=[38]-[41] </b></td>
						<td class="align-c"><b>[42]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct42)"/></td>
					</tr>
					<tr>
						<td class="align-c"><b>X</b></td>
						<td><b>Tỷ giá quy đổi</b></td>
						<td class="align-c"><b>[43]</b></td>
						 <td class="align-c"><xsl:value-of select="($tkchinh/ten_DonVi)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct43)"/></td>
					</tr>
				
					</table>
					<xsl:call-template name="tkhaiFooter"/>
					<br/>
				<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>         - Chỉ tiêu [07]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh, công ty điều hành chung.   </i></div>
				<div><i>         - Trường hợp một NNT khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt..</i></div>
				<div><i>          - Trường hợp dầu thô, condensate, khí thiên nhiên bán tại thị trường Việt Nam hoặc Chính phủ có quy định khác thì đồng tiền nộp thuế là đồng Việt Nam; tỷ giá quy đổi thực hiện theo quy định pháp luật về kế toán. </i></div>
				<div><i>         - USD: đô la Mỹ; VND: đồng Việt Nam. </i></div>
				<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>

				</div>

		</div>
	</xsl:template>		
</xsl:stylesheet>